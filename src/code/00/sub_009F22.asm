; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009F22: 009F22-009F56 (confirmed: executed in the CDL runs)

sub_009F22:
		cmpi.w  #$0006,($FF02).w
		bne.s   sub_009F56
		cmpi.w  #$0060,$0018(a0)
		bcs.s   sub_009F56
		jsr     sub_00AD2A(pc)
		cmpi.w  #$00F0,d6
		bgt.s   sub_009F96
		moveq.l #$20,d1
		tst.l   $001C(a0)
		bpl.s   loc_009F46
		neg.w   d1
loc_009F46:
		jsr     sub_00AD18(pc)
		tst.w   d6
		beq.s   loc_009F54
		cmpi.w  #$00F0,d6
		blt.s   sub_009F96
loc_009F54:
		rts
