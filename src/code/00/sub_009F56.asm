; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009F56: 009F56-009F6A (confirmed: executed in the CDL runs)

sub_009F56:
		moveq.l #$0C,d1
		tst.l   $001C(a0)
		bpl.s   loc_009F60
		neg.w   d1
loc_009F60:
		jsr     sub_00AD18(pc)
		tst.w   d6
		bne.s   sub_009F96
		rts
