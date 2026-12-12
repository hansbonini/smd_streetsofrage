; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007546: 007546-0075DE (confirmed: executed in the CDL runs)

sub_007546:
		ori.b   #$01,$0001(a0)
		move.w  ($E002).w,d0
		cmpi.b  #$03,$0040(a0)
		bcs.s   loc_007564
		addi.w  #$0160,d0
		cmp.w   $0010(a0),d0
		bcs.s   loc_007570
		rts
loc_007564:
		subi.w  #$0020,d0
		cmp.w   $0010(a0),d0
		bcs.s   loc_007570
		rts
loc_007570:
		andi.b  #$FE,$0001(a0)
		moveq.l #$00,d0
		move.b  $0040(a0),d0
		beq.s   loc_0075BE
		move.b  #$03,$0034(a0)
		moveq.l #$CB,d7
		jsr     sub_006ACA(pc)
		add.w   d0,d0
		move.w  loc_0075DC(pc,d0.w),$001C(a0)
		lea     ($B800).w,a1
		lea     ($B880).w,a2
		bchg.b  #$00,($FA17).w
		beq.s   loc_0075AA
		lea     ($B800).w,a2
		lea     ($B880).w,a1
loc_0075AA:
		tst.b   $0000(a1)
		bne.s   loc_0075B2
		movea.w a2,a1
loc_0075B2:
		move.w  $0014(a1),$0014(a0)
		move.w  $0018(a1),$0018(a0)
loc_0075BE:
		ori.b   #$01,$003A(a0)
		move.w  #$00A8,$0018(a0)
		lea     (SpriteMap_06ED72).l,a1
		jsr     sub_006ABC(pc)
		tst.w   $001C(a0)
		bne.w   sub_0095CE
loc_0075DC:
		rts
