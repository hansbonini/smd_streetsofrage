; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C7DE: 00C7DE-00C822 (confirmed: executed in the CDL runs)

sub_00C7DE:
		ori.b   #$0A,$0001(a0)
		move.w  #$0018,$0018(a0)
		move.w  #$0000,$0010(a0)
		move.l  #$000A0000,$001C(a0)
		move.l  #$FFFFD000,$005E(a0)
		lea     (SpriteMap_03A300).l,a1
		move.w  #$04E6,d1
		jsr     sub_00B1E2(pc)
		tst.b   $0058(a0)
		beq.s   loc_00C820
		move.w  #$0058,$0010(a0)
		move.b  #$02,$0030(a0)
loc_00C820:
		rts
