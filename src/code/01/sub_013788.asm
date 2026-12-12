; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013788: 013788-0137C6 (traced: reached by the static sweep)

sub_013788:
		jsr     (sub_0095CE).l
		andi.b  #$FB,$0001(a0)
		move.w  #$23B6,d1
		move.w  #$0018,d0
		tst.w   $001C(a0)
		bmi.s   loc_0137A6
		move.w  #$001A,d0
loc_0137A6:
		jsr     sub_0140CE(pc)
		move.l  #$00012000,$0062(a0)
		move.l  #$00000000,$0020(a0)
		move.b  #$01,$005B(a0)
		movea.w $005C(a0),a1
		rts
