"""Sega's Kosinski LZ: decoder and compressor."""

from .common import DecodeError, guard_output, le16
from .registry import REGISTRY


def _kosinski_decode(data):
    """Sega's decoder loads the next descriptor word as soon as the 16th bit
    of the current one is taken, before the data bytes of that bit's command
    (and even after the end marker's last bit)."""
    if len(data) < 2:
        raise DecodeError("kosinski: too short")
    pos = 0
    out = bytearray()

    def read():
        nonlocal pos
        if pos >= len(data):
            raise DecodeError("kosinski: stream ends before the end marker")
        value = data[pos]
        pos += 1
        return value

    def load():
        low = read()
        return (read() << 8) | low

    desc = load()
    left = 16

    def get_bit():
        nonlocal desc, left
        bit = desc & 1
        desc >>= 1
        left -= 1
        if left == 0:
            desc = load()
            left = 16
        return bit

    while True:
        guard_output(locals())
        if get_bit() == 1:
            out.append(read())
        else:
            if get_bit() == 1:
                low = read()
                high = read()
                offset = (low | ((high & 0xF8) << 5)) - 0x2000  # 13-bit, negative
                count = high & 7
                if count == 0:
                    count = read()
                    if count == 0:
                        break
                    if count == 1:
                        continue
                    count += 1
                else:
                    count += 2
            else:
                b0 = get_bit()
                b1 = get_bit()
                count = (b0 << 1 | b1) + 2
                raw = read()
                offset = raw - 256  # 8-bit, always negative
            start = len(out) + offset
            for index in range(count):
                at = start + index
                out.append(out[at] if 0 <= at < len(out) else 0)
    return bytes(out)


def _longest_match(data, at, window, least, most):
    """(length, start) of the longest earlier copy of data[at:], of `least` to
    `most` bytes and at most `window` back; (0, 0) without one. The nearest
    start wins a tie."""
    low = max(0, at - window)
    most = min(most, len(data) - at)
    best, start = 0, 0
    need = least
    while need <= most:
        found = data.rfind(data[at:at + need], low, at + need - 1)
        if found < 0:
            break
        best, start = need, found
        while best < most and data[found + best] == data[at + best]:
            best += 1
        need = best + 1
    return best, start


def _kosinski_encode(data):
    """The cheapest parse in bits: literal 9, short copy 12 (2-5 bytes, up to
    256 back), full copy 18 (3-9 bytes, up to 8192 back), long copy 26 (up to
    256 bytes). The bits a suffix costs never grow when it gets shorter, so
    only the longest copy of each kind has to be tried."""
    data = bytes(data)
    size = len(data)
    cost = [0] * (size + 1)
    step = [None] * size                # (length, start, kind)
    for at in range(size - 1, -1, -1):
        best, choice = 9 + cost[at + 1], (1, at, "literal")
        length, start = _longest_match(data, at, 256, 2, 5)
        if length and 12 + cost[at + length] < best:
            best, choice = 12 + cost[at + length], (length, start, "short")
        length, start = _longest_match(data, at, 8192, 3, 256)
        if length:
            full = min(length, 9)
            if 18 + cost[at + full] < best:
                best, choice = 18 + cost[at + full], (full, start, "full")
            if length > 9 and 26 + cost[at + length] < best:
                best, choice = 26 + cost[at + length], (length, start, "long")
        cost[at], step[at] = best, choice

    bits, payloads = [], []

    def put(token_bits, payload):
        """The payload follows the token's last bit."""
        bits.extend(token_bits)
        payloads.extend([b""] * (len(token_bits) - 1) + [payload])

    at = 0
    while at < size:
        length, start, kind = step[at]
        back = start - at
        if kind == "literal":
            put([1], data[at:at + 1])
        elif kind == "short":
            put([0, 0, (length - 2) >> 1, (length - 2) & 1], bytes((back & 0xFF,)))
        else:
            offset = back & 0x1FFF
            low, high = offset & 0xFF, (offset >> 5) & 0xF8
            put([0, 1], bytes((low, high | (length - 2))) if kind == "full"
                else bytes((low, high, length - 1)))
        at += length
    put([0, 1], bytes(3))               # a long copy of count byte 0 ends the stream
    return _emit_lsb_descriptor_words_eager(bits, payloads)


def _emit_lsb_descriptor_words_eager(bits, payloads):
    """16-bit LSB-first descriptor words, each one written as soon as the
    decoder takes the last bit of the previous word: before the payload of
    that bit, and also after the final bit when the bits fill the last word."""
    def word(start):
        value = 0
        for position, bit in enumerate(bits[start:start + 16]):
            value |= bit << position
        return le16(value)

    out = bytearray(word(0))
    for index, payload in enumerate(payloads):
        if (index + 1) % 16 == 0:
            out.extend(word(index + 1))
        out.extend(payload)
    return bytes(out)


REGISTRY.attach("lz-kosinski", _kosinski_decode, _kosinski_encode)
