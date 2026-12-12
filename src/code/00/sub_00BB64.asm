; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BB64: 00BB64-00BB92 (confirmed: executed in the CDL runs)

sub_00BB64:
		ori.b   #$0A,$0001(a0)
		move.w  #$000A,$0018(a0)
		tst.b   $0058(a0)
		bne.s   loc_00BB7E
		move.w  #$00B4,$0010(a0)
		bra.s   loc_00BB84
loc_00BB7E:
		move.w  #$00DE,$0010(a0)
loc_00BB84:
		lea     (SpriteMap_03A300).l,a1
		move.w  #$822F,d1
		jmp     loc_00B1E6(pc)
