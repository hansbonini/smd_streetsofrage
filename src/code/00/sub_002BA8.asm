; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002BA8: 002BA8-002C70 (confirmed: executed in the CDL runs)

sub_002BA8:
		btst.b  #$04,$0055(a0)
		bne.s   loc_002BBA
		moveq.l #$60,d0
		jsr     sub_002C74(pc)
		moveq.l #$00,d7
		rts
loc_002BBA:
		movea.w $004C(a0),a1
		cmpi.b  #$01,$0000(a1)
		sne.b   d6
		move.b  $0054(a0),d1
		andi.b  #$0C,d1
		beq.s   loc_002BE8
		andi.b  #$04,d1
		bne.s   loc_002BE0
		btst.b  #$00,$0030(a0)
		bne.s   loc_002C26
		bra.s   loc_002BE8
loc_002BE0:
		btst.b  #$00,$0030(a0)
		beq.s   loc_002C26
loc_002BE8:
		moveq.l #$6A,d0
		moveq.l #$08,d2
		bset.b  #$06,$0058(a0)
		beq.s   loc_002C12
		moveq.l #$00,d1
		move.b  $0061(a0),d1
		cmpi.b  #$6A,d1
		bcs.s   loc_002C12
		cmpi.b  #$6E,d1
		bcc.s   loc_002C12
		move.w  d1,d0
		addq.w  #$0002,d0
		cmpi.b  #$6E,d0
		bcs.s   loc_002C12
		moveq.l #$0C,d2
loc_002C12:
		tst.b   d6
		bne.s   loc_002C1A
		move.b  d2,$007D(a1)
loc_002C1A:
		move.b  d0,$0061(a0)
		jsr     sub_002C74(pc)
		moveq.l #$FF,d7
		rts
loc_002C26:
		jsr     sub_0035DC(pc)
		tst.b   d6
		bne.s   loc_002C40
		move.b  #$07,$007D(a1)
		tst.b   ($FA43).w
		beq.s   loc_002C40
		move.b  #$06,$007D(a1)
loc_002C40:
		cmpi.b  #$02,$0050(a0)
		beq.s   loc_002C5C
		moveq.l #$62,d0
		move.b  $0030(a0),d1
		andi.w  #$0003,d1
		add.b   data_002C70(pc,d1.w),d0
		bsr.s   sub_002C7E
		moveq.l #$FF,d7
		rts
loc_002C5C:
		tst.b   ($FA43).w
		beq.s   loc_002C68
		move.b  #$09,$007D(a1)
loc_002C68:
		moveq.l #$64,d0
		bsr.s   sub_002C74
		moveq.l #$FF,d7
		rts
