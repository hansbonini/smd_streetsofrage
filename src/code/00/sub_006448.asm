; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006448: 006448-0064B2 (confirmed: executed in the CDL runs)

sub_006448:
		subq.w  #$0001,$0050(a0)
		bne.s   loc_0064B0
		move.w  #$0002,$0050(a0)
		jsr     sub_007EBE(pc)
		bne.s   loc_0064B0
		move.b  #$0D,$0000(a6)
		bset.b  #$02,$0001(a6)
		move.b  #$01,$000B(a6)
		move.w  $0052(a0),d0
		andi.w  #$000F,d0
		lsl.w   #$02,d0
		move.w  #$0008,$001C(a6)
		move.w  #$000E,$0024(a6)
		move.w  data_0064B2(pc,d0.w),d1
		add.w   ($E002).w,d1
		subi.w  #$0030,d1
		move.w  d1,$0010(a6)
		move.w  data_0064B4(pc,d0.w),$0014(a6)
		addq.w  #$0001,$0052(a0)
		cmpi.w  #$0030,$0052(a0)
		bcs.s   loc_0064B0
		move.b  #$05,$0030(a0)
		move.w  #$0038,$0050(a0)
loc_0064B0:
		rts
