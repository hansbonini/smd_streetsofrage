; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013F0E: 013F0E-013F40 (traced: reached by the static sweep)

sub_013F0E:
		move.w  #$FFB2,d7
		jsr     (sub_01069E).l
		move.b  #$00,$005B(a0)
		move.b  #$08,$0030(a0)
		bclr.b  #$00,$0037(a0)
		beq.s   loc_013F3C
		move.b  #$00,$005B(a0)
		move.b  #$09,$0030(a0)
		jsr     sub_013FB4(pc)
loc_013F3C:
		jmp     sub_013F9A(pc)
