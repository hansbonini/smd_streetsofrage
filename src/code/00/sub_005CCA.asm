; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005CCA: 005CCA-005CE4 (confirmed: executed in the CDL runs)

sub_005CCA:
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_005CE2
		tst.w   d6
		beq.s   loc_005CDC
		cmpi.w  #$0060,d6
		bne.s   loc_005CE2
loc_005CDC:
		move.w  #$0088,$0018(a0)
loc_005CE2:
		rts
