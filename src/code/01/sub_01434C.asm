; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01434C: 01434C-014460 (traced: reached by the static sweep)

sub_01434C:
		cmpi.b  #$03,$0059(a0)
		bne.s   loc_014360
		move.b  #$00,$0059(a0)
		jsr     (sub_00949E).l
loc_014360:
		movea.w $0050(a0),a1
		tst.b   $0068(a1)
		beq.s   loc_014384
		addq.b  #$01,$0058(a0)
		moveq.l #$00,d1
		movea.w $0050(a1),a1
		jsr     (sub_0103D0).l
		movea.w $0050(a0),a1
		jsr     (sub_0103D0).l
loc_014384:
		movea.w $0052(a0),a1
		tst.b   $0068(a1)
		beq.s   loc_0143A8
		addq.b  #$02,$0058(a0)
		moveq.l #$00,d1
		movea.w $0050(a1),a1
		jsr     (sub_0103D0).l
		movea.w $0052(a0),a1
		jsr     (sub_0103D0).l
loc_0143A8:
		cmpi.b  #$03,$0058(a0)
		beq.s   loc_0143B2
		rts
loc_0143B2:
		tst.b   $0040(a0)
		bne.s   loc_0143C6
		move.w  #$0040,($FB0C).w
		move.b  #$01,($FA71).w
		rts
loc_0143C6:
		jsr     sub_012B02(pc)
		jmp     (sub_0092F0).l
loc_0143D0:
		cmpi.b  #$01,($B800).w
		beq.s   loc_0143F2
		cmpi.b  #$01,($B880).w
		beq.s   loc_0143F2
		andi.b  #$FB,$0001(a0)
		movea.w $0050(a0),a1
		andi.b  #$FB,$0001(a1)
		rts
loc_0143F2:
		bclr.b  #$00,($FA53).w
		bne.w   sub_014480
		tst.b   ($FA1A).w
		beq.s   loc_01440A
		move.b  #$01,$0067(a0)
		rts
loc_01440A:
		tst.b   $0067(a0)
		beq.s   loc_014458
		move.b  #$00,$0067(a0)
		subi.w  #$000A,$0032(a0)
		bgt.s   loc_014430
		move.b  #$01,$0069(a0)
		tst.b   ($FA1C).w
		beq.s   loc_014430
		move.b  #$01,$006A(a0)
loc_014430:
		cmpi.b  #$08,$0030(a0)
		bne.s   loc_014442
		movea.w $005C(a0),a1
		move.b  #$01,$0044(a1)
loc_014442:
		tst.b   $0030(a0)
		beq.s   loc_014458
		move.b  #$00,$005B(a0)
		move.b  #$06,$0030(a0)
		jsr     sub_015604(pc)
loc_014458:
		lea     jtbl_014460(pc),a1
		jmp     sub_012B3C(pc)
