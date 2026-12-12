; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B3C6: 00B3C6-00B42E (confirmed: executed in the CDL runs)

sub_00B3C6:
		jsr     (sub_007FB8).l
		jsr     (sub_03F284).l
		move.l  #$2E2D2C2B,d0
		jsr     sub_00A63A(pc)
		move.l  #$0000302F,d0
		jsr     sub_00A63A(pc)
		moveq.l #$00,d7
		jsr     sub_00B748(pc)
		moveq.l #$0D,d7
		jsr     sub_00B748(pc)
		lea     ($00FF0000).l,a1
		lea     ($00C00000).l,a2
		moveq.l #$0B,d7
loc_00B400:
		jsr     (sub_010496).l
		dbf     d7,loc_00B400
		lea     ($00FF0620).l,a1
		moveq.l #$00,d1
		moveq.l #$0B,d7
loc_00B414:
		jsr     (sub_0103D0).l
		dbf     d7,loc_00B414
		moveq.l #$01,d0
		jsr     (sub_03F65E).l
		move.b  #$03,($FA0E).w
		rts
