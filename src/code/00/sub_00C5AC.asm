; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C5AC: 00C5AC-00C604 (confirmed: executed in the CDL runs)

sub_00C5AC:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00C5EE
		move.w  #$0005,$0054(a0)
		moveq.l #$00,d0
		move.b  $0058(a0),d0
		addq.b  #$01,$0058(a0)
		cmpi.b  #$04,$0058(a0)
		bcc.s   loc_00C5F0
		lsl.w   #$03,d0
		move.w  d0,d1
		add.w   d0,d0
		add.w   d1,d0
		lea     (data_03F556).l,a1
		lea     $00(a1,d0.w),a1
		lea     ($F402).w,a2
		moveq.l #$05,d7
loc_00C5E2:
		move.l  (a1)+,(a2)+
		dbf     d7,loc_00C5E2
		move.b  #$01,($FA01).w
loc_00C5EE:
		rts
loc_00C5F0:
		move.b  #$00,$0058(a0)
		move.w  #$003C,$0054(a0)
		move.b  #$02,$0030(a0)
		rts
