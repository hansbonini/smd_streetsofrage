; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009F6A: 009F6A-009F96 (confirmed: executed in the CDL runs)

sub_009F6A:
		jsr     sub_00AD2A(pc)
		beq.w   sub_00973E
		moveq.l #$0A,d1
		tst.l   $001C(a0)
		bpl.s   loc_009F7C
		neg.w   d1
loc_009F7C:
		jsr     sub_00AD18(pc)
		tst.w   d6
		beq.s   loc_009F1A
		cmpi.w  #$00F0,d6
		bgt.s   loc_009F1A
		bsr.s   sub_009F96
		jsr     sub_003B8A(pc)
		bne.w   loc_009F0A
		rts
