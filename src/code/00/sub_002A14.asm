; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002A14: 002A14-002A22 (confirmed: executed in the CDL runs)

sub_002A14:
		subq.b  #$01,$0041(a0)
		bne.s   loc_002A20
		moveq.l #$78,d0
		jmp     sub_002EE8(pc)
loc_002A20:
		rts
