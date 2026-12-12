; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009FE6: 009FE6-00A00E (confirmed: executed in the CDL runs)

sub_009FE6:
		moveq.l #$08,d2
		tst.l   $0020(a0)
		bpl.s   loc_009FF0
		neg.w   d2
loc_009FF0:
		jsr     sub_00AD1E(pc)
		tst.w   d6
		beq.w   loc_009F1A
		cmpi.w  #$0100,d6
		bgt.w   loc_009F1A
		bsr.s   sub_00A00E
		jsr     sub_003B8A(pc)
		bne.w   loc_009F0A
		rts
