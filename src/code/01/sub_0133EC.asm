; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0133EC: 0133EC-01342A (traced: reached by the static sweep)

sub_0133EC:
		jsr     sub_01296A(pc)
		cmpi.w  #$001E,$0054(a0)
		bne.s   loc_01341A
		jsr     (sub_0095E8).l
		subq.w  #$0004,$0032(a0)
		ble.s   loc_01341C
		move.l  $001C(a0),d0
		asr.l   #$01,d0
		move.l  d0,$001C(a0)
		move.w  #$0005,$0054(a0)
		move.b  #$04,$005B(a0)
loc_01341A:
		rts
loc_01341C:
		move.b  #$00,$005B(a0)
		move.b  #$0E,$0030(a0)
		rts
