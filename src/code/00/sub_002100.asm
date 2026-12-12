; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002100: 002100-00211C (confirmed: executed in the CDL runs)

sub_002100:
		subq.b  #$01,$000D(a0)
		bne.s   loc_00211A
		moveq.l #$00,d0
		move.b  $0030(a0),d0
		addq.b  #$02,d0
		jsr     sub_002EF2(pc)
		move.l  #$FFF9C000,$0024(a0)
loc_00211A:
		rts
