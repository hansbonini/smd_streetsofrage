; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B118: 00B118-00B132 (confirmed: executed in the CDL runs)

sub_00B118:
		cmpi.b  #$01,$0000(a0)
		beq.s   loc_00B128
		cmpi.b  #$07,$0000(a0)
		bne.s   loc_00B130
loc_00B128:
		move.b  (a1)+,$0052(a0)
		move.b  (a1)+,$0053(a0)
loc_00B130:
		rts
