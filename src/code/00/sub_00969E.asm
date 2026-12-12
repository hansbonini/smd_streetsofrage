; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00969E: 00969E-0096C0 (confirmed: executed in the CDL runs)

sub_00969E:
		movea.w $003E(a0),a5
		cmpa.w  #$B900,a5
		bcs.s   loc_0096BE
		cmpa.w  #$C900,a5
		bcs.s   loc_0096BA
		tst.w   $0052(a5)
		beq.s   loc_0096BE
		movea.w $0052(a5),a5
		bra.s   loc_0096BE
loc_0096BA:
		movea.w $003E(a5),a5
loc_0096BE:
		bra.s   loc_0096C4
