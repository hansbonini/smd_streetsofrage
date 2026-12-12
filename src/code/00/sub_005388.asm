; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005388: 005388-0053A2 (confirmed: executed in the CDL runs)

sub_005388:
		tst.b   ($FF22).w
		beq.s   loc_0053A0
		tst.b   ($FF25).w
		beq.s   loc_0053A0
		move.b  #$FA,$0060(a0)
		move.b  #$01,$0030(a0)
loc_0053A0:
		rts
