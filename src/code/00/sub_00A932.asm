; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A932: 00A932-00A9A4 (confirmed: executed in the CDL runs)

sub_00A932:
		lea     ($FB22).w,a4
		move.w  (a4)+,d3
		beq.s   loc_00A954
		move.w  #$0004,d4
loc_00A93E:
		move.w  (a4)+,d0
		beq.s   loc_00A950
		movea.w d0,a1
		jsr     sub_00ABA4(pc)
		bne.w   loc_00A98C
		subq.b  #$01,d3
		beq.s   loc_00A954
loc_00A950:
		dbf     d4,loc_00A93E
loc_00A954:
		cmpi.b  #$03,($FF18).w
		bne.s   loc_00A9A0
		lea     ($B800).w,a1
		cmpa.w  $003E(a0),a1
		bne.s   loc_00A96A
		lea     ($B880).w,a1
loc_00A96A:
		lea     $0064(a1),a2
		tst.w   (a2)+
		beq.s   loc_00A9A0
		moveq.l #$00,d1
		move.b  $0003(a0),d1
		beq.s   loc_00A9A0
		jsr     sub_00AB24(pc)
		beq.s   loc_00A9A0
		tst.b   $0034(a1)
		beq.s   loc_00A98A
		moveq.l #$02,d7
		bra.s   loc_00A98C
loc_00A98A:
		moveq.l #$00,d7
loc_00A98C:
		move.w  a0,$007E(a1)
		move.b  d7,$007C(a1)
		cmpi.b  #$03,d7
		bne.s   loc_00A99C
		moveq.l #$FF,d7
loc_00A99C:
		tst.b   d7
		rts
loc_00A9A0:
		moveq.l #$00,d7
		rts
