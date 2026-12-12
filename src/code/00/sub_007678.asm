; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007678: 007678-007724 (traced: reached by the static sweep)

sub_007678:
		moveq.l #$C2,d7
		jsr     sub_006ACA(pc)
		move.b  #$01,($FA0D).w
		move.w  $0010(a0),d4
		subi.w  #$0010,d4
		move.w  $0014(a0),d5
		subq.w  #$0004,d5
		move.w  $0018(a0),d6
		moveq.l #$0F,d3
		lea     data_00773E(pc),a2
loc_00769C:
		jsr     sub_007EA8(pc)
		bne.s   loc_0076DE
		subq.w  #$0004,d6
		move.b  #$44,$0000(a6)
		move.w  d4,$0010(a6)
		move.w  d5,$0014(a6)
		move.w  d6,$0018(a6)
		move.w  (a2)+,d0
		ext.l   d0
		asl.l   #$08,d0
		move.l  d0,$001C(a6)
		move.w  (a2)+,d0
		ext.l   d0
		asl.l   #$08,d0
		move.l  d0,$0024(a6)
		move.b  (a2)+,$000B(a6)
		moveq.l #$00,d0
		move.b  (a2)+,d0
		move.b  data_00773A(pc,d0.w),d0
		add.w   d0,$0010(a6)
		dbf     d3,loc_00769C
loc_0076DE:
		lea     ($00FF8000).l,a4
		move.l  #$45000003,(a4)+
		move.w  #$0005,(a4)+
		move.w  #$000D,(a4)+
		lea     data_007724(pc),a1
		movea.l ($E032).w,a6
		moveq.l #$06,d3
loc_0076FC:
		moveq.l #$02,d2
loc_0076FE:
		moveq.l #$00,d0
		move.b  (a1)+,d0
		lsl.w   #$03,d0
		move.l  $00(a6,d0.w),(a4)+
		move.l  $04(a6,d0.w),$0008(a4)
		dbf     d2,loc_0076FE
		lea     $000C(a4),a4
		dbf     d3,loc_0076FC
		move.b  #$01,($FA18).w
		jmp     sub_006C6E(pc)
