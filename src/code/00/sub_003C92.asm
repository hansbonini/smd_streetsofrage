; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003C92: 003C92-003CAE (confirmed: executed in the CDL runs)

sub_003C92:
		moveq.l #$00,d2
		moveq.l #$F8,d3
		moveq.l #$08,d1
		tst.w   $001C(a0)
		bpl.s   loc_003CA0
		neg.w   d1
loc_003CA0:
		jsr     sub_00AD30(pc)
		add.w   d7,d7
		move.w  jtbl_003CAE(pc,d7.w),d7
		jmp     jtbl_003CAE(pc,d7.w)
