; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CA32: 00CA32-00CA6A (confirmed: executed in the CDL runs)

sub_00CA32:
		ori.b   #$0A,$0001(a0)
		move.w  #$00D8,$0018(a0)
		move.w  #$0140,$0010(a0)
		move.w  #$FFFC,$001C(a0)
		lea     (SpriteMap_03A300).l,a1
		move.w  #$C031,d1
		jsr     sub_00B1DE(pc)
		addq.b  #$03,$000A(a0)
		tst.b   $0058(a0)
		beq.s   loc_00CA68
		move.w  #$00C8,$0010(a0)
loc_00CA68:
		rts
