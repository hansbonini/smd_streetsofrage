; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01087A: 01087A-0109D6 (confirmed: executed in the CDL runs)

sub_01087A:
		tst.b   ($FA1F).w
		bne.w   loc_010920
		tst.b   ($FA71).w
		bne.s   loc_0108CC
		jsr     sub_011A36(pc)
		tst.b   ($FA49).w
		bne.w   loc_010976
		jsr     sub_010D2E(pc)
		bne.w   loc_010948
		jsr     sub_010C88(pc)
		jsr     sub_0115CC(pc)
		jsr     sub_011B4C(pc)
		jsr     sub_0117FC(pc)
		jsr     sub_0112F2(pc)
		jsr     sub_011210(pc)
		jsr     sub_00AD8E(pc)
		jsr     sub_011346(pc)
		jsr     sub_017FC2(pc)
		jsr     (sub_0084BA).l
		jmp     (sub_000436).l
loc_0108CC:
		jsr     sub_010576(pc)
		bne.s   loc_010946
		moveq.l #$E1,d7
		jsr     sub_01069E(pc)
		clr.b   ($FA71).w
		tst.b   ($FF2A).w
		bne.s   loc_0108F8
		bclr.b  #$00,($FA4B).w
		bne.s   loc_0108F8
		tst.b   ($FF34).w
		bne.s   loc_01090E
		move.w  #$0018,($FF00).w
		rts
loc_0108F8:
		moveq.l #$0C,d0
		btst.b  #$07,($FF2A).w
		beq.s   loc_010904
		moveq.l #$00,d0
loc_010904:
		move.w  d0,($FF00).w
		clr.b   ($FF2A).w
		rts
loc_01090E:
		clr.b   ($FF34).w
		move.w  #$0005,($FF02).w
		move.w  #$0028,($FF00).w
		rts
loc_010920:
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_010930
		cmpi.w  #$003F,($FB0C).w
		bcs.s   loc_010936
loc_010930:
		jsr     (sub_018AF8).l
loc_010936:
		jsr     (sub_000436).l
		jsr     sub_0105CC(pc)
		bne.s   loc_010946
		clr.b   ($FA1F).w
loc_010946:
		rts
loc_010948:
		bclr.b  #$01,($FA46).w
		beq.s   loc_010974
		moveq.l #$09,d7
		moveq.l #$05,d6
		lea     data_0109F6(pc),a3
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_010970
		lea     data_010A46(pc),a3
		btst.b  #$07,($FF44).w
		beq.s   loc_010970
		lea     data_010A1E(pc),a3
loc_010970:
		jmp     sub_010B2E(pc)
loc_010974:
		rts
loc_010976:
		bclr.b  #$00,($FA52).w
		beq.s   loc_010984
		move.b  #$BF,($F00A).w
loc_010984:
		bclr.b  #$01,($FA49).w
		bne.s   loc_0109B0
		subq.b  #$01,($FA4A).w
		bne.s   loc_0109D4
		clr.b   ($FA49).w
		jsr     sub_011B12(pc)
		move.w  #$0055,($FB00).w
		moveq.l #$00,d0
		move.b  ($FF18).w,d0
		add.w   d0,d0
		move.w  loc_0109D4(pc,d0.w),d0
		jmp     jtbl_0109D6(pc,d0.w)
loc_0109B0:
		moveq.l #$0F,d7
		moveq.l #$08,d6
		lea     data_010A6E(pc),a3
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_0109D0
		lea     data_010AEE(pc),a3
		btst.b  #$07,($FF44).w
		beq.s   loc_0109D0
		lea     data_010AAE(pc),a3
loc_0109D0:
		jmp     sub_010B2E(pc)
loc_0109D4:
		rts
