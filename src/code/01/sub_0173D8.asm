; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0173D8: 0173D8-017494 (traced: reached by the static sweep)

sub_0173D8:
		bclr.b  #$00,$0001(a0)
		bclr.b  #$06,$0001(a0)
		cmpi.b  #$09,$0030(a1)
		beq.s   loc_017400
		movea.w $006E(a0),a1
		move.w  $0008(a1),d1
		lsr.w   #$01,d1
		lea     data_017494(pc),a2
		move.b  $00(a2,d1.w),d1
		bne.s   loc_01740E
loc_017400:
		bset.b  #$00,$0001(a0)
		bset.b  #$06,$0001(a0)
		rts
loc_01740E:
		lea     $00(a2,d1.w),a2
		move.b  $000A(a1),d1
		move.b  $00(a2,d1.w),d1
		lsl.w   #$02,d1
		lea     data_0173A0(pc,d1.w),a2
		move.b  (a2)+,d1
		ext.w   d1
		add.w   $0010(a1),d1
		move.w  d1,$0010(a0)
		moveq.l #$00,d1
		move.b  (a2)+,d1
		add.w   $0014(a1),d1
		move.w  d1,$0014(a0)
		move.w  $0018(a1),d0
		move.b  (a2)+,d1
		sub.w   d1,d0
		move.w  d0,$0018(a0)
		moveq.l #$00,d0
		move.b  (a2)+,d0
		cmp.w   $0008(a0),d0
		bne.s   loc_017450
		rts
loc_017450:
		cmpi.w  #$0040,d0
		bcs.s   loc_017488
		bne.s   loc_017462
		move.l  #$000E0000,$001C(a0)
		bra.s   loc_01746A
loc_017462:
		move.l  #$FFF20000,$001C(a0)
loc_01746A:
		move.l  #$00048000,$0020(a0)
		addq.b  #$01,$0030(a0)
		move.b  #$20,$006B(a0)
		move.w  d0,-(a7)
		moveq.l #$B5,d7
		jsr     (sub_01069E).l
		move.w  (a7)+,d0
loc_017488:
		lea     (SpriteMap_02E8B4).l,a1
		jmp     (sub_00B1A2).l
