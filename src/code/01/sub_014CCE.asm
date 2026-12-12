; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014CCE: 014CCE-014CF6 (traced: reached by the static sweep)

sub_014CCE:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_014CE6
		bclr.b  #$02,$0037(a0)
		move.b  #$00,$005B(a0)
		move.b  #$03,$0030(a0)
loc_014CE6:
		jsr     sub_0154E0(pc)
		movea.w $005C(a0),a1
		move.b  #$00,$007C(a1)
		rts
