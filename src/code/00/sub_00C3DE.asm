; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C3DE: 00C3DE-00C3FE (confirmed: executed in the CDL runs)

sub_00C3DE:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00C3FC
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$76,$0000(a1)
		move.w  #$0028,$0054(a0)
		move.b  #$02,$0030(a0)
loc_00C3FC:
		rts
