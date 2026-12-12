; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01296A: 01296A-0129DE (traced: reached by the static sweep)

sub_01296A:
		move.w  #$00A0,d0
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_01297A
		move.w  #$00A8,d0
loc_01297A:
		cmp.w   $0018(a0),d0
		ble.s   loc_012996
		move.l  $005E(a0),d0
		add.l   d0,$001C(a0)
		move.l  $0062(a0),d0
		add.l   d0,$0024(a0)
		jmp     (sub_00B20E).l
loc_012996:
		move.w  d0,$0018(a0)
		move.w  #$0000,$001A(a0)
		move.w  #$FFA3,d7
		jsr     (sub_01069E).l
		cmpi.l  #$00010000,$0024(a0)
		ble.s   loc_0129C8
		neg.l   $0024(a0)
		move.l  $0024(a0),d0
		asr.l   #$03,d0
		move.l  d0,$0024(a0)
		jmp     (sub_00B20E).l
loc_0129C8:
		move.l  #$00000000,$0024(a0)
		move.w  #$001E,$0054(a0)
		move.b  #$03,$005B(a0)
		rts
