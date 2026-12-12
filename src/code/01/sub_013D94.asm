; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013D94: 013D94-013DE6 (traced: reached by the static sweep)

sub_013D94:
		andi.b  #$FB,$0001(a0)
		move.w  #$000C,$0008(a0)
		jsr     sub_014048(pc)
		move.w  $0008(a0),d0
		move.w  #$225C,d1
		jsr     sub_0140CE(pc)
		move.l  #$00000000,$0020(a0)
		move.l  #$FFEE0000,$001C(a0)
		move.l  #$00020000,$005E(a0)
		btst.b  #$01,$0009(a0)
		bne.s   loc_013DD8
		neg.l   $001C(a0)
		neg.l   $005E(a0)
loc_013DD8:
		move.w  #$0005,$0054(a0)
		move.b  #$01,$005B(a0)
		rts
