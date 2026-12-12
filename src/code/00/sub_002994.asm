; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002994: 002994-0029AC (confirmed: executed in the CDL runs)

sub_002994:
		moveq.l #$10,d0
		btst.b  #$00,$0030(a0)
		bne.s   loc_0029A0
		neg.w   d0
loc_0029A0:
		add.w   d0,$0010(a0)
		addi.w  #$0010,$0018(a0)
		rts
