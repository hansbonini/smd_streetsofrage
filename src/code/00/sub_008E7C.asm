; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008E7C: 008E7C-008E96 (confirmed: executed in the CDL runs)

sub_008E7C:
		moveq.l #$02,d0
		bset.b  #$02,$0001(a0)
		move.b  #$5A,($F91C).w
		addq.b  #$01,$0030(a0)
loc_008E8E:
		movea.l $0004(a0),a1
		jmp     sub_00B1A2(pc)
