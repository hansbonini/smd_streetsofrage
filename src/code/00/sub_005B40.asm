; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005B40: 005B40-005B94 (confirmed: executed in the CDL runs)

sub_005B40:
		subq.w  #$0001,$0052(a0)
		bne.s   loc_005B92
		addq.b  #$01,$0030(a0)
		bset.b  #$02,$0001(a0)
		jsr     sub_007EBE(pc)
		move.b  #$05,$0000(a6)
		move.w  $0010(a0),$0010(a6)
		move.w  $0018(a0),$0018(a6)
		move.w  $0014(a0),$0014(a6)
		bset.b  #$02,$0001(a6)
		move.w  #$0006,$0052(a6)
		move.w  #$003C,$0054(a6)
		move.b  #$03,$000B(a6)
		moveq.l #$CD,d7
		tst.b   ($FA1C).w
		bne.s   loc_005B8E
		moveq.l #$A9,d7
loc_005B8E:
		jmp     sub_005976(pc)
loc_005B92:
		rts
