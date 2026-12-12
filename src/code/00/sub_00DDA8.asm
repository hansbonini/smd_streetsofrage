; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00DDA8: 00DDA8-00DDCA (confirmed: executed in the CDL runs)

sub_00DDA8:
		jsr     sub_00937A(pc)
		btst.b  #$00,$0001(a0)
		bne.s   loc_00DDC8
		move.b  $0040(a0),d0
		andi.b  #$0F,d0
		cmpi.b  #$04,d0
		bne.s   loc_00DDC8
		bset.b  #$00,$0001(a0)
loc_00DDC8:
		rts
