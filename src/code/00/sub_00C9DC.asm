; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C9DC: 00C9DC-00CA14 (confirmed: executed in the CDL runs)

sub_00C9DC:
		ori.b   #$0A,$0001(a0)
		move.w  #$00D8,$0018(a0)
		move.w  #$0000,$0010(a0)
		move.w  #$0004,$001C(a0)
		lea     (SpriteMap_03A300).l,a1
		move.w  #$C031,d1
		jsr     sub_00B1DE(pc)
		addq.b  #$02,$000A(a0)
		tst.b   $0058(a0)
		beq.s   loc_00CA12
		move.w  #$0080,$0010(a0)
loc_00CA12:
		rts
