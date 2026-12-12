; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001586: 001586-001622 (confirmed: executed in the CDL runs)

sub_001586:
		move.b  ($FC05).w,d0
		andi.b  #$03,d0
		beq.s   loc_0015C4
		moveq.l #$B9,d7
		jsr     (sub_01069E).l
		move.w  $0040(a0),$0042(a0)
		andi.b  #$01,d0
		beq.s   loc_0015B2
		subq.w  #$0001,$0040(a0)
		bcc.s   loc_0015C4
		move.w  #$0002,$0040(a0)
		bra.s   loc_0015C4
loc_0015B2:
		addq.w  #$0001,$0040(a0)
		cmpi.w  #$0003,$0040(a0)
		bcs.s   loc_0015C4
		move.w  #$0000,$0040(a0)
loc_0015C4:
		subq.b  #$01,$000D(a0)
		bne.s   loc_0015E2
		move.b  $000C(a0),$000D(a0)
		addq.b  #$01,$000A(a0)
		cmpi.b  #$02,$000A(a0)
		bcs.s   loc_0015E2
		move.b  #$00,$000A(a0)
loc_0015E2:
		moveq.l #$00,d0
		move.b  $000A(a0),d0
		lsl.w   #$02,d0
		move.w  $0040(a0),d1
		cmpi.b  #$01,($FA09).w
		bne.s   loc_001608
		cmpi.b  #$01,d1
		bne.s   loc_001608
		move.w  $0042(a0),d2
		move.b  data_001630(pc,d2.w),d1
		move.w  d1,$0040(a0)
loc_001608:
		add.w   d1,d1
		move.w  data_00162A(pc,d1.w),($DA00).w
		move.l  data_001622(pc,d0.w),($DA02).w
		move.w  #$00F0,($DA06).w
		clr.l   ($DA08).w
		rts
