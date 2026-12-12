; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006D72: 006D72-006D88 (confirmed: executed in the CDL runs)

sub_006D72:
		subq.b  #$01,$0047(a0)
		bne.s   loc_006D86
		move.b  #$04,$0047(a0)
		addq.b  #$01,$000A(a0)
		addq.b  #$01,$0030(a0)
loc_006D86:
		rts
