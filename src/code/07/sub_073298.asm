; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073298: 073298-0732D2 (confirmed: executed in the CDL runs)

sub_073298:
		move.w  #$0100,($00A11100).l
loc_0732A0:
		btst.b  #$00,($00A11100).l
		bne.s   loc_0732A0
		btst.b  #$07,($00A01FFD).l
		beq.s   loc_0732C4
		move.w  #$0000,($00A11100).l
		nop
		nop
		nop
		bra.s   sub_073298
loc_0732C4:
		move.b  ($00A04000).l,d2
		btst.l  #$07,d2
		bne.s   loc_0732C4
		rts
