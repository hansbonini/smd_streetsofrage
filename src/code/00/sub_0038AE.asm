; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0038AE: 0038AE-0038C0 (confirmed: executed in the CDL runs)

sub_0038AE:
		tst.l   $0024(a0)
		bmi.s   sub_00389A
		move.l  #$00008800,d0
		add.l   d0,$0024(a0)
		rts
