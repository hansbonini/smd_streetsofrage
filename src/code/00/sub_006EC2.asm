; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006EC2: 006EC2-006F1E (confirmed: executed in the CDL runs)

sub_006EC2:
		move.w  $0060(a0),d0
		add.w   d0,d0
		move.w  data_006F3E(pc,d0.w),d0
		bmi.w   sub_006C6E
		move.w  ($E01E).w,d1
		addi.w  #$0140,d1
		cmp.w   d0,d1
		bcs.s   loc_006F1C
		addq.w  #$0001,$0060(a0)
		move.b  #$01,($FA54).w
loc_006EE6:
		addq.b  #$01,$0030(a0)
		move.w  #$0008,$0062(a0)
		lea     data_006F1E(pc),a1
		moveq.l #$03,d6
loc_006EF6:
		jsr     sub_007EEA(pc)
		bne.s   loc_006F1C
		move.b  #$12,$0000(a6)
		move.w  (a1)+,d0
		add.w   d1,d0
		move.w  d0,$0010(a6)
		move.w  (a1)+,$0014(a6)
		move.w  (a1)+,$0018(a6)
		addq.w  #$0001,a1
		move.b  (a1)+,$0060(a6)
		dbf     d6,loc_006EF6
loc_006F1C:
		rts
