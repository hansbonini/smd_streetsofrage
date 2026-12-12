; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005ACC: 005ACC-005B14 (confirmed: executed in the CDL runs)

sub_005ACC:
		subq.w  #$0001,$0052(a0)
		bne.s   sub_005B14
		addq.b  #$01,$0030(a0)
		jsr     sub_007EBE(pc)
		move.b  #$05,$0000(a6)
		move.w  $0010(a0),$0010(a6)
		move.w  $0018(a0),$0018(a6)
		subi.w  #$0010,$0018(a6)
		move.w  $0018(a0),$0060(a6)
		subi.w  #$0020,$0060(a6)
		move.w  $0014(a0),$0014(a6)
		subq.w  #$0004,$0014(a6)
		move.b  #$02,$000B(a6)
		move.w  #$FFFD,$0024(a6)
