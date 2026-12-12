; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00354E: 00354E-00357C (confirmed: executed in the CDL runs)

sub_00354E:
		tst.b   $0056(a0)
		bne.s   loc_00355A
		andi.b  #$04,$004B(a0)
loc_00355A:
		btst.b  #$02,$004B(a0)
		bne.s   loc_00357A
		move.w  $004C(a0),d0
		beq.s   loc_00357A
		movea.w d0,a1
		move.b  $0034(a1),d0
		beq.s   loc_00357A
		move.b  d0,$0056(a0)
		ori.b   #$04,$004B(a0)
loc_00357A:
		rts
