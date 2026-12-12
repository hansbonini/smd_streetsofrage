; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C822: 00C822-00C844 (confirmed: executed in the CDL runs)

sub_00C822:
		cmpi.w  #$0058,$0010(a0)
		bgt.s   loc_00C836
		move.l  $005E(a0),d0
		add.l   d0,$001C(a0)
		jmp     sub_00B20E(pc)
loc_00C836:
		move.w  #$0058,$0010(a0)
		move.b  #$02,$0030(a0)
		rts
