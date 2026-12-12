; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017F9C: 017F9C-017FC2 (confirmed: executed in the CDL runs)

sub_017F9C:
		tst.b   $005D(a0)
		beq.s   loc_017FC0
		movea.w $005E(a0),a6
		cmpa.w  #$B900,a6
		bcs.s   loc_017FC0
		cmpa.w  #$C900,a6
		bcc.s   loc_017FC0
		moveq.l #$00,d7
		move.b  d7,$005D(a6)
		move.w  d7,$005E(a6)
		move.b  d7,$0040(a6)
loc_017FC0:
		rts
