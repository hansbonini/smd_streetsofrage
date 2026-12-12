; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011210: 011210-0112B8 (confirmed: executed in the CDL runs)

sub_011210:
		lea     ($EE00).w,a5
loc_011214:
		tst.w   $0000(a5)
		beq.s   loc_011270
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_011272
loc_011222:
		subq.w  #$0001,$0002(a5)
		bne.s   loc_01126A
loc_011228:
		move.b  #$01,($FA01).w
		move.w  $0004(a5),$0002(a5)
		addq.w  #$0001,$0006(a5)
		move.w  $0006(a5),d0
		cmp.w   $0008(a5),d0
		bcs.s   loc_011248
		moveq.l #$00,d0
		move.w  d0,$0006(a5)
loc_011248:
		move.w  $000C(a5),d5
		move.w  d5,d7
		lsl.w   #$02,d5
		mulu.w  d0,d5
		movea.w $000A(a5),a6
		lea     $00(a6,d5.w),a6
		subq.w  #$0001,d7
		lea     ($F400).w,a2
loc_011260:
		move.w  (a6)+,d0
		move.w  (a6)+,$00(a2,d0.w)
		dbf     d7,loc_011260
loc_01126A:
		lea     $000E(a5),a5
		bra.s   loc_011214
loc_011270:
		rts
loc_011272:
		cmpi.w  #$0001,$0006(a5)
		beq.s   loc_011222
		cmpi.w  #$0003,$0006(a5)
		beq.s   loc_011222
		cmpi.w  #$0004,$0006(a5)
		beq.s   loc_011222
		cmpi.w  #$0006,$0006(a5)
		beq.s   loc_011222
		cmpi.w  #$0003,($FB2E).w
		bcc.s   loc_01126A
		move.w  ($FB2E).w,d0
		add.w   d0,d0
		move.w  data_0112B8(pc,d0.w),d1
		cmp.w   ($E002).w,d1
		bcs.s   loc_01126A
		addq.w  #$0001,($FB2E).w
		move.w  #$0003,$0002(a5)
		jmp     loc_011228(pc)
