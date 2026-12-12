; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B42E: 00B42E-00B558 (confirmed: executed in the CDL runs)

sub_00B42E:
		jsr     (sub_007FB8).l
		lea     ($00FF0000).l,a1
		move.w  #$01B3,d7
		moveq.l #$00,d1
loc_00B440:
		jsr     sub_0103D0(pc)
		dbf     d7,loc_00B440
		jsr     (sub_03F284).l
		move.w  #$0EEE,($F402).w
		move.w  #$0888,($F418).w
		moveq.l #$05,d7
loc_00B45C:
		jsr     sub_00B748(pc)
		dbf     d7,loc_00B45C
		move.l  #$40000000,($00C00004).l
		lea     ($00FF0000).l,a1
		lea     ($00C00000).l,a2
		move.w  #$0017,d7
loc_00B47E:
		jsr     (sub_010496).l
		dbf     d7,loc_00B47E
		move.l  #$5AC00000,($00C00004).l
		lea     ($00FF0BE0).l,a1
		lea     ($00C00000).l,a2
		move.w  #$00B1,d7
loc_00B4A2:
		jsr     (sub_010496).l
		dbf     d7,loc_00B4A2
		move.w  #$0607,d0
		btst.b  #$07,($00A10001).l
		bne.s   loc_00B4BE
		move.w  #$0809,d0
loc_00B4BE:
		moveq.l #$00,d7
		move.b  d0,d7
		lsr.w   #$08,d0
		jsr     sub_00B748(pc)
		move.b  d0,d7
		jsr     sub_00B748(pc)
		move.l  #$49A00002,($00C00004).l
		lea     ($00FF0000).l,a1
		lea     ($00C00000).l,a2
		move.w  #$0034,d7
loc_00B4E8:
		jsr     (sub_010496).l
		dbf     d7,loc_00B4E8
		moveq.l #$0A,d7
		jsr     sub_00B748(pc)
		moveq.l #$00,d1
		lea     ($00FF5E00).l,a1
		moveq.l #$07,d7
loc_00B502:
		jsr     (sub_0103D0).l
		dbf     d7,loc_00B502
		moveq.l #$00,d1
		lea     ($00FFE400).l,a1
		jsr     (sub_0103D0).l
		jsr     (sub_0103D0).l
		moveq.l #$0B,d7
		jsr     sub_00B748(pc)
		moveq.l #$0C,d7
		jsr     sub_00B748(pc)
		moveq.l #$01,d7
		move.w  #$20D6,d6
		move.l  #$00800000,d4
loc_00B538:
		movem.l d7,-(a7)
		jsr     sub_00B9BA(pc)
		movem.l (a7)+,d7
		dbf     d7,loc_00B538
		moveq.l #$00,d0
		jsr     (sub_03F65E).l
		moveq.l #$25,d0
		jsr     sub_00A63A(pc)
		rts
