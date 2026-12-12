; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C6EE: 00C6EE-00C732 (confirmed: executed in the CDL runs)

sub_00C6EE:
		ori.b   #$0A,$0001(a0)
		move.w  #$0090,$0018(a0)
		move.w  #$0140,$0010(a0)
		move.l  #$FFF60000,$001C(a0)
		move.l  #$00002800,$005E(a0)
		lea     (SpriteMap_03A300).l,a1
		move.w  #$422F,d1
		jsr     sub_00B1DA(pc)
		tst.b   $0058(a0)
		beq.s   loc_00C730
		move.w  #$00A0,$0010(a0)
		move.b  #$02,$0030(a0)
loc_00C730:
		rts
