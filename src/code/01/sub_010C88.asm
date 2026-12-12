; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010C88: 010C88-010CA8 (confirmed: executed in the CDL runs)

sub_010C88:
		tst.b   ($FA79).w
		bne.s   loc_010CF2
		tst.b   ($FA1A).w
		bne.s   loc_010CF2
		subq.w  #$0001,($FB58).w
		bne.s   loc_010CF2
		move.w  #$005A,($FB58).w
		jsr     sub_010CF4(pc)
		bne.s   loc_010CF2
		moveq.l #$0C,d7
