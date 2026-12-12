; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006652: 006652-0066A6 (confirmed: executed in the CDL runs)

sub_006652:
		jsr     sub_007EBE(pc)
		bne.s   loc_00669A
		move.w  $0056(a0),d1
		addq.w  #$0001,d1
		move.w  d1,$0056(a6)
		move.b  #$0E,$0000(a6)
		move.w  $0010(a0),$0010(a6)
		move.w  $0014(a0),$0014(a6)
		move.w  $0018(a0),$0018(a6)
		move.b  loc_00669A+$B(pc,d1.w),d0
		ext.w   d0
		add.w   d0,$0014(a6)
		move.b  data_0066B4(pc,d1.w),d0
		ext.w   d0
		tst.b   d2
		bpl.s   loc_006690
		neg.w   d0
loc_006690:
		add.w   d0,$0010(a6)
		move.b  d2,$000B(a6)
		rts
loc_00669A:
		subq.b  #$01,$0030(a0)
		move.w  #$0001,$0050(a0)
		rts
