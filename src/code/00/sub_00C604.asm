; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C604: 00C604-00C618 (confirmed: executed in the CDL runs)

sub_00C604:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00C616
		move.w  #$0005,$0054(a0)
		move.b  #$01,$0030(a0)
loc_00C616:
		rts
