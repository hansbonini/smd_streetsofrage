; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000308: 000308-0003BA (confirmed: executed in the CDL runs)

sub_000308:
		move.b  ($00A10001).l,d0
		move.b  d0,d7
		andi.b  #$0F,d0
		beq.s   loc_000320
		move.l  #$53454741,($00A14000).l
loc_000320:
		btst.b  #$06,($00A1000D).l
		bne.s   loc_00036E
		movea.l #$00000200,a0
		movea.l #$000001A4,a1
		move.l  (a1),d0
		moveq.l #$00,d2
loc_00033A:
		add.w   (a0)+,d2
		cmp.l   a0,d0
		bcc.s   loc_00033A
		movea.l #$0000018E,a1
		cmp.w   (a1),d2
		bne.w   sub_000412
		lea     ($FF40).w,a1
		moveq.l #$00,d1
		jsr     (sub_0103D0).l
		jsr     (sub_0103F0).l
		move.b  d7,($FF44).w
		jsr     (sub_012832).l
		jsr     (sub_011992).l
loc_00036E:
		lea     ($00FF0000).l,a1
		moveq.l #$00,d1
		move.w  #$01F9,d7
loc_00037A:
		jsr     (sub_0103D0).l
		dbf     d7,loc_00037A
		lea     ($FF00).w,a1
		jsr     (sub_0103F0).l
		jsr     sub_007F50(pc)
		jsr     sub_007FB8(pc)
		jsr     (sub_01061C).l
		jsr     (sub_01199E).l
loc_0003A2:
		moveq.l #$00,d0
		move.w  ($FF00).w,d0
		add.w   d0,d0
		move.l  jtbl_0003BA(pc,d0.w),d0
		movea.l d0,a0
		jsr     (a0)
		jsr     (sub_010502).l
		bra.s   loc_0003A2
