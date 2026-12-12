; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018758: 018758-018778 (traced: reached by the static sweep)

sub_018758:
		lea     ($FB02).w,a6
		tst.w   -$0002(a6)
		beq.s   loc_018770
		moveq.l #$0C,d7
		jsr     sub_010DCA(pc)
		jsr     sub_010CCC(pc)
		jsr     sub_01881C(pc)
loc_018770:
		lea     ($FC44).w,a6
		moveq.l #$02,d0
		bra.s   loc_0187D0
