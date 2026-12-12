; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00450C: 00450C-0045D4 (confirmed: executed in the CDL runs)

sub_00450C:
		lea     $0064(a0),a2
		lea     $0070(a1),a3
		move.w  $0008(a2),d0
		cmp.w   $000A(a3),d0
		bgt.s   loc_004550
		move.w  $000A(a2),d0
		cmp.w   $0008(a3),d0
		blt.s   loc_004550
		move.w  $0000(a2),d0
		cmp.w   $0002(a3),d0
		bgt.s   loc_004550
		move.w  $0002(a2),d0
		cmp.w   $0000(a3),d0
		blt.s   loc_004550
		move.w  $0004(a2),d0
		cmp.w   $0006(a3),d0
		bgt.s   loc_004550
		move.w  $0006(a2),d0
		cmp.w   $0004(a3),d0
		bge.s   loc_004554
loc_004550:
		moveq.l #$00,d7
		rts
loc_004554:
		tst.b   $0034(a0)
		bne.s   loc_004596
		cmpi.b  #$02,d5
		beq.s   loc_004550
		cmpi.b  #$02,d6
		beq.s   loc_004550
		move.b  #$03,$007C(a0)
		move.b  #$01,$007C(a1)
		move.w  $0008(a0),d0
		andi.b  #$02,d0
		move.w  $0008(a1),d1
		andi.b  #$02,d1
		eor.b   d1,d0
		beq.s   loc_00458E
		move.b  #$02,$007D(a1)
		bra.s   loc_0045CA
loc_00458E:
		move.b  #$03,$007D(a1)
		bra.s   loc_0045CA
loc_004596:
		move.b  #$02,$007C(a0)
		move.b  #$01,$007C(a1)
		lea     FrameAttrTable(pc),a2
		move.w  $0008(a0),d0
		lsr.w   #$01,d0
		andi.b  #$FE,d0
		adda.w  $00(a2,d0.w),a2
		move.b  $0050(a0),d0
		move.b  $00(a2,d0.w),d0
		add.b   $000A(a0),d0
		move.b  $03(a2,d0.w),d0
		lsr.b   #$04,d0
		move.b  d0,$007D(a1)
loc_0045CA:
		move.w  a1,$007E(a0)
		move.w  a0,$007E(a1)
		rts
