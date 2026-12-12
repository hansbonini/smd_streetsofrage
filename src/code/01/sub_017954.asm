; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017954: 017954-01797E (traced: reached by the static sweep)

sub_017954:
		move.l  #$00010000,d0
		cmpi.w  #$0020,$0052(a0)
		bcs.s   loc_01796E
		cmpi.w  #$0018,$0052(a0)
		bcc.s   loc_017970
		moveq.l #$00,d0
		bra.s   loc_017978
loc_01796E:
		neg.l   d0
loc_017970:
		tst.b   $0061(a0)
		beq.s   loc_017978
		neg.l   d0
loc_017978:
		move.l  d0,$0020(a0)
		rts
