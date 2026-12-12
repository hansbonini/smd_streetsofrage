; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0157C4: 0157C4-0157EC (traced: reached by the static sweep)

sub_0157C4:
		move.w  #$2343,$000E(a0)
		movea.l $0004(a0),a1
		moveq.l #$0E,d0
		tst.b   $0058(a0)
		beq.s   loc_0157D8
		moveq.l #$0C,d0
loc_0157D8:
		move.b  #$00,$0058(a0)
		jsr     (sub_00B1A2).l
		move.b  #$03,$0030(a0)
		rts
