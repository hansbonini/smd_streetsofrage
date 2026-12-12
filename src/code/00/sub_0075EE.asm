; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0075EE: 0075EE-00760C (confirmed: executed in the CDL runs)

sub_0075EE:
		move.l  #$0000E800,d0
		tst.l   $0024(a0)
		bmi.s   loc_007600
		move.l  #$00006800,d0
loc_007600:
		add.l   d0,$0024(a0)
		jsr     sub_00B20E(pc)
		jmp     loc_007110(pc)
