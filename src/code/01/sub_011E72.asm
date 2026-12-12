; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011E72: 011E72-011EA6 (traced: reached by the static sweep)

sub_011E72:
		tst.b   ($FF22).w
		bne.s   loc_011E92
		tst.b   ($FF25).w
		beq.s   loc_011EA4
		clr.b   ($FA43).w
		move.b  #$01,($FA56).w
		bclr.b  #$06,($B84B).w
		bne.s   loc_011EA0
		bra.s   loc_011EA4
loc_011E92:
		move.b  #$01,($FA56).w
		bclr.b  #$06,($B8CB).w
		beq.s   loc_011EA4
loc_011EA0:
		addq.w  #$0001,($DE04).w
loc_011EA4:
		rts
