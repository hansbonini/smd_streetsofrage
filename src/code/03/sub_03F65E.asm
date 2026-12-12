; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_03F65E: 03F65E-03F680 (confirmed: executed in the CDL runs)

sub_03F65E:
		lea     (data_03F680).l,a0
		lsl.w   #$03,d0
		move.b  $00(a0,d0.w),($FA31).w
		move.b  $01(a0,d0.w),($FA33).w
		move.b  $02(a0,d0.w),($FA32).w
		move.l  $04(a0,d0.w),($FC24).w
		rts
