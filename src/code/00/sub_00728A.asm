; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00728A: 00728A-0072D2 (traced: reached by the static sweep)

sub_00728A:
		bset.b  #$00,$0031(a0)
		bne.s   loc_0072B6
		jsr     (sub_0104D8).l
		andi.w  #$001F,d0
		move.b  d0,$0050(a0)
		andi.w  #$0007,d0
		add.w   d0,d0
		move.w  data_0072D2(pc,d0.w),d0
		ext.l   d0
		move.l  d0,$001C(a0)
		ori.b   #$04,$0001(a0)
loc_0072B6:
		subq.b  #$01,$0050(a0)
		bne.w   sub_00B20E
		move.b  #$10,$0050(a0)
		move.b  #$05,$0030(a0)
		andi.b  #$FB,$0001(a0)
		rts
