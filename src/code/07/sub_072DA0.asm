; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072DA0: 072DA0-072DCC (confirmed: executed in the CDL runs)

sub_072DA0:
		bra.w   sub_072F8A
loc_072DA4:
		addi.b  #$B6,d0
		jsr     sub_073298(pc)
		move.b  d0,($00A01FFF).l
		nop
		nop
		nop
		move.w  #$0000,($00A11100).l
		move.b  #$00,($00FFF000).l
		bra.w   loc_072F72
