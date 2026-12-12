"""Enigma tilemap bit packing: decoder and compressor."""

from .bitio import BitWriter
from .common import DecodeError, EncodeError, be16, guard_output
from .registry import REGISTRY


# The routine masks an index of n bits with word n of a table whose first word is
# for one bit. For none it uses the word before the table: the BRA.S $60D8.
_ENIGMA_NO_INDEX = 0x60D8
_ENIGMA_FLAGS = ((0x8000, "or"), (0x4000, "add"), (0x2000, "add"), (0x1000, "or"), (0x0800, "or"))


def _enigma_decode(data, *, base=0):
    """`base` is the word Sega's routine takes in D0 (low word only): added to
    the incrementing and the common word, and the start of every inline word,
    which then gets OR $8000 (priority), ADD $4000/$2000 (palette), OR
    $1000/$0800 (flips) for its flag bits and ADD its tile index. With no
    index bits the index is what the routine's 16-bit window still holds of the
    bits already read, masked with _ENIGMA_NO_INDEX; `unread` follows how many
    unread bits that window has."""
    base &= 0xFFFF
    if len(data) < 6:
        raise DecodeError("mixedenigma: too short")
    pos = 0

    def read_byte():
        nonlocal pos
        if pos >= len(data):
            raise DecodeError("mixedenigma: stream ends before its end marker")
        value = data[pos]
        pos += 1
        return value

    inline_bits = read_byte()
    render_flags_mask = read_byte()
    high = read_byte()
    low = read_byte()
    increment_word = (((high << 8) | low) + base) & 0xFFFF
    high = read_byte()
    low = read_byte()
    literal_word = (((high << 8) | low) + base) & 0xFFFF
    descriptor = 0
    descriptor_left = 0
    history = 0                             # the last 16 bits read
    unread = 16

    def refill(count):
        """The window after `count` bits: one more byte below nine unread bits."""
        nonlocal unread
        unread -= count
        if unread < 9:
            unread += 8

    def pop_bit():
        nonlocal descriptor, descriptor_left, history
        if descriptor_left == 0:
            value = read_byte()
            if value is None:
                return None
            descriptor = value
            descriptor_left = 8
        bit = (descriptor >> 7) & 1
        history = (history << 1 | bit) & 0xFFFF
        descriptor = (descriptor << 1) & 0xFF
        descriptor_left -= 1
        return bit

    def pop_bits(count):
        value = 0
        for _ in range(count):
            bit = pop_bit()
            if bit is None:
                return None
            value = (value << 1) | bit
        return value

    def inline_value():
        nonlocal unread
        word = base
        for index, (flag, how) in enumerate(_ENIGMA_FLAGS):
            if render_flags_mask & (1 << (4 - index)):
                bit = pop_bit()
                if bit is None:
                    return None
                unread -= 1
                if bit:
                    word = word | flag if how == "or" else word + flag
        if inline_bits == 0:
            tile_index = history & (1 << 16 - unread) - 1 & _ENIGMA_NO_INDEX
        else:
            tile_index = pop_bits(inline_bits)
        if tile_index is None:
            return None
        if unread > inline_bits:
            refill(inline_bits)
        else:                               # the window is read again from the stream
            unread += 16 - inline_bits
        return (word + tile_index) & 0xFFFF

    out = bytearray()

    def write_word(value):
        out.extend(((value >> 8) & 0xFF, value & 0xFF))

    while True:
        guard_output(locals())
        first = pop_bit()
        if first is None:
            break
        if first == 1:
            high_bits = pop_bits(2)
            if high_bits is None:
                break
            action = 2 + high_bits
        else:
            second = pop_bit()
            if second is None:
                break
            action = second
        count_bits = pop_bits(4)
        if count_bits is None:
            break
        count = count_bits + 1
        refill(6 if action < 2 else 7)
        if action == 5 and count == 16:
            break
        if action == 0:
            for _ in range(count):
                write_word(increment_word)
                increment_word = (increment_word + 1) & 0xFFFF
        elif action == 1:
            for _ in range(count):
                write_word(literal_word)
        elif action == 2:
            value = inline_value()
            if value is None:
                break
            for _ in range(count):
                write_word(value)
        elif action == 3:
            value = inline_value()
            if value is None:
                break
            for _ in range(count):
                write_word(value)
                value = (value + 1) & 0xFFFF
        elif action == 4:
            value = inline_value()
            if value is None:
                break
            for _ in range(count):
                write_word(value)
                value = (value - 1) & 0xFFFF
        elif action == 5:
            for _ in range(count):
                value = inline_value()
                if value is None:
                    return bytes(out)
                write_word(value)
    return bytes(out)


# The header holds an increment word, a literal word and the width and flag bits
# of an inline word; the commands repeat one of them 1-16 times. For one header
# the cheapest command list is a shortest path over the words, with the number
# of increments already taken as part of the state. The headers worth trying
# come from the words themselves.

_ENIGMA_INC, _ENIGMA_LITERAL, _ENIGMA_SAME, _ENIGMA_UP, _ENIGMA_DOWN, _ENIGMA_LIST = range(6)
_ENIGMA_PREFIX = ((0, 2), (1, 2), (4, 3), (5, 3), (6, 3), (7, 3))     # (bits, length)
_ENIGMA_BEAM = 4
_ENIGMA_HEADERS = 4                     # increment and literal words tried, each


def _enigma_need(words):
    """(index bits, flag mask) an inline word needs to hold every word given. Never
    zero index bits: the routine then uses bits it has already read."""
    index = flags = 0
    for word in words:
        index |= word & 0x7FF
        flags |= word >> 11
    return max(1, index.bit_length()), flags


def _enigma_run(words, at, step):
    """How many words from `at` change by `step` each, up to 16."""
    count = 1
    while (count < 16 and at + count < len(words)
           and words[at + count] == (words[at] + step * count) & 0xFFFF):
        count += 1
    return count


def _enigma_solve(words, runs, header, beam):
    """(cost in bits, commands as (action, start, count)) of the cheapest list
    found for a header (increment, literal, index bits, mask), or None."""
    increment, literal, width, mask = header
    size = len(words)
    value_bits = width + bin(mask).count("1")
    fits = [(word & 0x7FF) < 1 << width and not (word >> 11) & ~mask for word in words]
    states = [{} for _ in range(size + 1)]      # increments taken -> (cost, previous, command)
    states[0][0] = (0, None, None)
    for at in range(size):
        kept = sorted(states[at].items(), key=lambda item: (item[1][0], -item[0]))[:beam]
        states[at] = dict(kept)
        word = words[at]
        for taken, (cost, _, _) in kept:
            moves = []
            if word == (increment + taken) & 0xFFFF:
                moves += [(_ENIGMA_INC, 6, count) for count in range(1, runs[1][at] + 1)]
            if word == literal:
                moves += [(_ENIGMA_LITERAL, 6, count) for count in range(1, runs[0][at] + 1)]
            if fits[at]:
                for action, kind in ((_ENIGMA_SAME, 0), (_ENIGMA_UP, 1), (_ENIGMA_DOWN, 2)):
                    moves += [(action, 7 + value_bits, count)
                              for count in range(2, runs[kind][at] + 1)]
                for count in range(1, min(15, size - at) + 1):
                    if not fits[at + count - 1]:
                        break
                    moves.append((_ENIGMA_LIST, 7 + count * value_bits, count))
            for action, price, count in moves:
                then = taken + count if action == _ENIGMA_INC else taken
                target = states[at + count]
                if then not in target or cost + price < target[then][0]:
                    target[then] = (cost + price, taken, (action, at, count))
    if not states[size]:
        return None
    taken = min(states[size], key=lambda k: (states[size][k][0], k))
    total, commands, at = states[size][taken][0], [], size
    while at:
        _, taken, command = states[at][taken]
        commands.append(command)
        at = command[1]
    return total, commands[::-1]


def _enigma_headers(words, runs):
    """Increment and literal words worth trying, by the bits each would save."""
    width, mask = _enigma_need(words)
    value_bits = width + bin(mask).count("1")

    def saved(count):
        return min(7 + value_bits, count * value_bits + 1) - 6

    literal, ends = {}, {}
    at = 0
    while at < len(words):
        count = _enigma_run(words, at, 0)
        literal[words[at]] = literal.get(words[at], 0) + saved(count)
        at += count
    for word in literal:                        # the chain each increment word starts
        score = run = 0
        following = word
        for value in words:
            if value == following:
                following, run = (following + 1) & 0xFFFF, run + 1
            elif run:
                score, run = score + saved(run), 0
        ends[word] = score + (saved(run) if run else 0)

    def best(scores):
        return sorted(scores, key=lambda word: (-scores[word], word))[:_ENIGMA_HEADERS]

    # A word that alone forces wider inline words may be worth a header word.
    wide = [word for word in literal
            if _enigma_need([other for other in literal if other != word]) != (width, mask)]
    return (best(ends), best(literal) + best({word: literal[word] for word in wide}))


def _enigma_commands(words):
    """(header, commands) of the shortest stream found."""
    runs = [[_enigma_run(words, at, step) for at in range(len(words))] for step in (0, 1, -1)]
    increments, literals = _enigma_headers(words, runs)
    solved = {}

    def solve(header, beam):
        key = header, beam
        if key not in solved:
            solved[key] = _enigma_solve(words, runs, header, beam)
        return solved[key]

    tried = []
    for increment in increments:
        for literal in dict.fromkeys(literals):
            need = _enigma_need([word for word in words if word != literal])
            found = solve((increment, literal, *need), 1)
            if found is not None:
                tried.append((found[0], (increment, literal, *need)))
    best = None
    for _, header in sorted(tried)[:_ENIGMA_HEADERS]:
        improving = True
        current = solve(header, _ENIGMA_BEAM)
        while improving:                        # narrower inline words, while it pays
            improving = False
            increment, literal, width, mask = header
            inline = [words[at + offset] for action, at, count in current[1]
                      if action >= _ENIGMA_SAME
                      for offset in range(count if action == _ENIGMA_LIST else 1)]
            others = [_enigma_need(inline)] + [(width - 1, mask)] * (width > 1)
            others += [(width, mask & ~(1 << bit)) for bit in range(5) if mask >> bit & 1]
            for need in others:
                narrower = (increment, literal, *need)
                found = solve(narrower, _ENIGMA_BEAM)
                if found is not None and (found[0], *need) < (current[0], *header[2:]):
                    header, current, improving = narrower, found, True
                    break
        if best is None or (current[0], header) < (best[1][0], best[0]):
            best = header, current
    return best[0], best[1][1]


def _enigma_encode(data):
    """The stream for base word 0. With another base the decoder adds it to
    every word, unless a priority or flip bit is set in both."""
    if len(data) % 2:
        raise EncodeError("enigma: output length must be even")
    words = [(data[index] << 8) | data[index + 1] for index in range(0, len(data), 2)]
    (increment, literal, width, mask), commands = (
        _enigma_commands(words) if words else ((0, 0, 1, 0), []))
    writer = BitWriter(msb_first=True)
    for action, at, count in commands:
        writer.write_bits(*_ENIGMA_PREFIX[action])
        writer.write_bits(count - 1, 4)
        if action < _ENIGMA_SAME:
            continue
        for word in words[at:at + (count if action == _ENIGMA_LIST else 1)]:
            for bit in range(4, -1, -1):
                if mask >> bit & 1:
                    writer.write_bits(word >> 11 + bit & 1, 1)
            writer.write_bits(word & 0x7FF, width)
    writer.write_bits(0x7F, 7)                  # list, count sixteen: the end marker
    return (bytes((width, mask)) + bytes(be16(increment)) + bytes(be16(literal))
            + bytes(writer.flush(pad=0)))


REGISTRY.attach("delta-enigma", _enigma_decode, _enigma_encode)
