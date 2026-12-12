; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005A12: 005A12-005A78 (confirmed: executed in the CDL runs)

sub_005A12:
		tst.l   ($DCD0).w
		bne.s   loc_005A76
		moveq.l #$CE,d7
		jsr     sub_005976(pc)
		lea     data_005A78(pc),a6
		jsr     (sub_01053E).l
		addq.b  #$01,$0030(a0)
		bclr.b  #$00,$0001(a0)
		move.w  #$0018,$001C(a0)
		jsr     sub_007ED4(pc)
		movea.w a6,a1
		moveq.l #$00,d1
		jsr     (sub_0103D0).l
		move.b  #$05,$0000(a6)
		move.w  $0010(a0),$0010(a6)
		move.w  $0018(a0),$0018(a6)
		move.w  $0014(a0),$0014(a6)
		addq.w  #$0004,$0014(a6)
		bset.b  #$02,$0001(a6)
		move.b  #$01,$000B(a6)
		move.w  a6,$0050(a0)
		move.w  a0,$0050(a6)
loc_005A76:
		rts
