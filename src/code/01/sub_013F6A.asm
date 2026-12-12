; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013F6A: 013F6A-013F9A (traced: reached by the static sweep)

sub_013F6A:
		movem.l d7,-(a7)
		move.w  #$FFB2,d7
		jsr     (sub_01069E).l
		movem.l (a7)+,d7
		subq.w  #$0001,$0032(a0)
		bclr.b  #$00,$0037(a0)
		move.b  #$00,$005B(a0)
		move.b  #$09,$0030(a0)
		jsr     sub_013FB4(pc)
		jmp     sub_013F9A(pc)
