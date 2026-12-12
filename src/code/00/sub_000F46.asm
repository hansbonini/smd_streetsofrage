; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000F46: 000F46-000FE2 (confirmed: executed in the CDL runs)

sub_000F46:
		move.l  (a1)+,($FA60).w
		move.w  (a1),($FA6A).w
		moveq.l #$00,d0
		move.b  (a1)+,d0
		andi.b  #$0F,($FA6A).w
		bclr.l  #$07,d0
		bne.s   loc_000FA0
		move.w  d0,d1
		andi.b  #$0F,d1
		lsr.b   #$04,d0
		tst.b   d0
		beq.s   loc_000F8A
		addq.b  #$08,d0
		move.b  d0,($FA6C).w
		add.w   d0,d0
		lea     (Palettes_01FACC).l,a6
		move.w  $00(a6,d0.w),d0
		lea     $00(a6,d0.w),a6
		movem.l d1/a1,-(a7)
		jsr     (a5)
		movem.l (a7)+,d1/a1
loc_000F8A:
		move.w  d1,d0
		add.w   d0,d0
		lea     (Palettes_01FACC).l,a6
		move.w  $00(a6,d0.w),d0
		lea     $00(a6,d0.w),a6
		adda.w  (a6),a6
		bra.s   loc_000FB4
loc_000FA0:
		lea     (data_01C3A8).l,a6
		add.w   d0,d0
		move.w  d0,d1
		add.w   d0,d0
		add.w   d1,d0
		movea.l $02(a6,d0.w),a6
		movea.l (a6),a6
loc_000FB4:
		movem.l a1,-(a7)
		jsr     (a5)
		movem.l (a7)+,a1
		moveq.l #$00,d0
		move.b  (a1)+,d0
		add.w   d0,d0
		lea     (Palettes_01FACC).l,a6
		move.w  $00(a6,d0.w),d0
		lea     $00(a6,d0.w),a6
		adda.w  $0002(a6),a6
		movem.l a1,-(a7)
		jsr     (a5)
		movem.l (a7)+,a1
		rts
