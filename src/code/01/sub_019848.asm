; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019848: 019848-019922 (confirmed: executed in the CDL runs)

sub_019848:
		jsr     (sub_00804C).l
		lea     ($00FF0000).l,a1
		moveq.l #$00,d1
		move.w  #$007F,d7
loc_01985A:
		jsr     (sub_0103D0).l
		dbf     d7,loc_01985A
		lea     (StageLoadTable).l,a2
		move.w  ($FF02).w,d0
		add.w   d0,d0
		lea     data_0199B6(pc),a1
		move.w  $00(a1,d0.w),($00C00004).l
		adda.w  $00(a2,d0.w),a2
		moveq.l #$01,d7
loc_019882:
		move.l  (a2)+,($00C00004).l
		movea.l (a2)+,a0
		movem.l d7/a2,-(a7)
		lea     ($00FF8000).l,a1
		jsr     (sub_0085A2).l
		lea     ($00FF8000).l,a1
		lea     ($00C00000).l,a2
		move.w  #$0096,d7
loc_0198AA:
		jsr     (sub_010496).l
		dbf     d7,loc_0198AA
		movem.l (a7)+,d7/a2
		dbf     d7,loc_019882
		moveq.l #$02,d7
		moveq.l #$00,d0
		lea     data_0199AA(pc),a3
loc_0198C4:
		movea.l (a2)+,a0
		movea.l (a3)+,a1
		movem.l d7/a2-a3,-(a7)
		tst.w   d7
		beq.s   loc_0198D8
		jsr     (sub_0082D6).l
		bra.s   loc_0198DE
loc_0198D8:
		jsr     (sub_0085A2).l
loc_0198DE:
		movem.l (a7)+,d7/a2-a3
		dbf     d7,loc_0198C4
		movea.l (a2)+,a6
		movea.l a2,a5
		jsr     (sub_010538).l
		movea.l a5,a2
		move.l  #$00FF4000,($E032).w
		move.l  #$00FF4800,($E132).w
		lea     ($E000).w,a1
		lea     ($00FF0000).l,a4
		bsr.s   sub_019922
		lea     ($E100).w,a1
		lea     ($00FF2000).l,a4
		bsr.s   sub_019922
		jsr     sub_019BD8(pc)
		jmp     sub_019AD6(pc)
