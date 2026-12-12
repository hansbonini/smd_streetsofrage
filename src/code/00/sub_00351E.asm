; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00351E: 00351E-00352E (confirmed: executed in the CDL runs)

sub_00351E:
		movea.w $007E(a0),a1
		moveq.l #$00,d7
		move.b  $0034(a1),d7
		bne.s   sub_00352E
		move.b  $0056(a0),d7
