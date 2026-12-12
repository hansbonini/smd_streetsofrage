; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013822: 013822-013886 (traced: reached by the static sweep)

sub_013822:
		move.b  #$01,($FA79).w
		jsr     (sub_00949E).l
		move.w  #$FFB2,d7
		jsr     (sub_01069E).l
		andi.b  #$FB,$0001(a0)
		move.l  #$00000000,$0020(a0)
		move.l  #$00000000,$005E(a0)
		move.l  #$00000F00,$0062(a0)
		move.l  #$00070000,$001C(a0)
		move.l  #$FFFC0000,$0024(a0)
		move.w  #$0012,d0
		move.w  #$23B6,d1
		jsr     sub_0140CE(pc)
		jsr     sub_014048(pc)
		jsr     sub_01401E(pc)
		neg.l   $001C(a0)
		move.b  #$01,$005B(a0)
		rts
