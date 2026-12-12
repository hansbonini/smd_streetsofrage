; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01581C: 01581C-01585A (traced: reached by the static sweep)

sub_01581C:
		move.w  #$23FE,$000E(a0)
		move.w  #$001E,$0008(a0)
		tst.w   $0058(a0)
		bmi.s   loc_015834
		move.w  #$001C,$0008(a0)
loc_015834:
		move.b  #$00,$000A(a0)
		move.w  #$0000,$0058(a0)
		move.b  #$01,$0030(a0)
		rts
loc_015848:
		moveq.l #$01,d0
		swap    d0
		move.b  $0030(a0),d0
		add.w   d0,d0
		move.w  $00(a1,d0.w),d0
		movea.l d0,a1
		jmp     (a1)
