; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007E42: 007E42-007E54 (confirmed: executed in the CDL runs)

sub_007E42:
		subq.b  #$01,$0060(a0)
		bne.s   loc_007E52
		move.b  #$01,($FA0D).w
		jmp     sub_006C6E(pc)
loc_007E52:
		rts
