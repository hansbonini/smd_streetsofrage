; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004F4C: 004F4C-004F62 (confirmed: executed in the CDL runs)

sub_004F4C:
		btst.b  #$01,$004B(a0)
		beq.s   loc_004F60
		subq.b  #$01,$0049(a0)
		bne.s   loc_004F60
		bclr.b  #$01,$004B(a0)
loc_004F60:
		rts
