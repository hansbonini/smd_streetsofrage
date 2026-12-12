; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0071FE: 0071FE-007214 (confirmed: executed in the CDL runs)

sub_0071FE:
		btst.b  #$06,($FA05).w
		beq.s   loc_007212
		move.w  ($F50E).w,d0
		beq.s   loc_007212
		move.b  #$01,$000A(a0)
loc_007212:
		rts
