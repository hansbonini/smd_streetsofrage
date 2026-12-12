; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01569C: 01569C-0156E0 (traced: reached by the static sweep)

sub_01569C:
		movea.w $0050(a0),a1
		move.l  $0010(a0),$0010(a1)
		move.l  $0014(a0),$0014(a1)
		move.l  $0018(a0),$0018(a1)
		lea     (data_035054).l,a2
		lsl.w   #$02,d0
		move.w  $00(a2,d0.w),d1
		add.w   d1,$0010(a1)
		move.w  $02(a2,d0.w),d1
		add.w   d1,$0018(a1)
		rts
loc_0156CC:
		move.b  #$00,$0058(a1)
		tst.w   $001C(a0)
		bmi.s   loc_0156DE
		move.b  #$01,$0058(a1)
loc_0156DE:
		rts
