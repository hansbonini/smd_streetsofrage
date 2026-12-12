; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0077FC: 0077FC-0078A2 (traced: reached by the static sweep)

sub_0077FC:
		moveq.l #$00,d1
		lea     ($00FFA000).l,a1
		moveq.l #$2F,d7
loc_007806:
		jsr     (sub_0103D0).l
		dbf     d7,loc_007806
		moveq.l #$00,d0
		move.b  ($FF18).w,d0
		muls.w  #$000E,d0
		lea     data_0077B4(pc),a2
		lea     $00(a2,d0.w),a2
		lea     ($00FF8000).l,a4
		move.l  (a2)+,(a4)+
		move.l  (a2)+,(a4)+
		move.w  (a2)+,d2
		move.w  (a2)+,d0
		lea     data_0078A2(pc,d0.w),a1
		movea.l ($E032).w,a6
		move.w  (a2)+,d1
loc_00783A:
		moveq.l #$00,d0
		move.b  (a1)+,d0
		lsl.w   #$03,d0
		move.l  $00(a6,d0.w),(a4)+
		move.l  $04(a6,d0.w),$00(a4,d1.w)
		dbf     d2,loc_00783A
		cmpi.b  #$03,($FF18).w
		beq.s   loc_00786C
		lea     $04(a4,d1.w),a4
		move.w  #$00B7,d0
		bsr.s   sub_0078AE
		lea     $04(a4,d1.w),a4
		move.w  #$004B,d0
		bsr.s   sub_0078AE
		bra.s   loc_007898
loc_00786C:
		lea     $04(a4,d1.w),a4
		move.w  #$00B7,d0
		bsr.s   sub_0078AE
		move.w  #$00B7,d0
		bsr.s   sub_0078AE
		move.w  #$00B7,d0
		bsr.s   sub_0078AE
		lea     $04(a4,d1.w),a4
		move.w  #$004B,d0
		bsr.s   sub_0078AE
		move.w  #$004B,d0
		bsr.s   sub_0078AE
		move.w  #$004B,d0
		bsr.s   sub_0078AE
loc_007898:
		move.b  #$01,($FA18).w
		jmp     sub_006C6E(pc)
