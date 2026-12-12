; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0087C6: 0087C6-008880 (traced: reached by the static sweep)

sub_0087C6:
		lea     ($B800).w,a1
		moveq.l #$00,d1
		move.w  #$0034,d7
loc_0087D0:
		jsr     sub_0103D0(pc)
		dbf     d7,loc_0087D0
		moveq.l #$8F,d7
		jsr     sub_01069E(pc)
		lea     ($F910).w,a1
		jsr     sub_010408(pc)
		move.w  #$0003,($FF06).w
		move.w  #$0001,($E000).w
		move.l  #$00002726,d0
		jsr     sub_00A63A(pc)
		lea     (Kos_0389A0).l,a0
		lea     ($00FF7000).l,a1
		jsr     (sub_0085A2).l
		moveq.l #$31,d7
		move.l  #$78000003,($00C00004).l
		lea     ($00FF7000).l,a1
		lea     ($00C00000).l,a2
loc_008826:
		jsr     sub_0104C6(pc)
		dbf     d7,loc_008826
		moveq.l #$00,d0
		move.b  ($FF1E).w,d0
		tst.b   ($FF22).w
		beq.s   loc_00883E
		move.b  ($FF1F).w,d0
loc_00883E:
		move.w  d0,($F90C).w
		lea     (data_01F596).l,a0
		lea     ($00FF8000).l,a1
		jsr     (sub_0085A2).l
		moveq.l #$02,d0
		jsr     sub_00A5F4(pc)
		lea     data_008880(pc),a1
		movea.l (a1)+,a6
		jsr     sub_010538(pc)
		move.w  ($F90C).w,d0
		lsl.w   #$02,d0
		movea.l $00(a1,d0.w),a6
		jsr     sub_010538(pc)
		move.w  #$0040,($FB0C).w
		move.b  #$04,($B900).w
		rts
