; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008454: 008454-008484 (confirmed: executed in the CDL runs)

sub_008454:
		movem.l a1-a2,-(a7)
		lea     ArtCueTable(pc),a1
		add.w   d0,d0
		move.w  $00(a1,d0.w),d0
		lea     $00(a1,d0.w),a1
		lea     ($DCD0).w,a2
loc_00846A:
		tst.l   (a2)
		beq.s   loc_008472
		addq.w  #$0006,a2
		bra.s   loc_00846A
loc_008472:
		move.w  (a1)+,d0
		bmi.s   loc_00847E
loc_008476:
		move.l  (a1)+,(a2)+
		move.w  (a1)+,(a2)+
		dbf     d0,loc_008476
loc_00847E:
		movem.l (a7)+,a1-a2
		rts
