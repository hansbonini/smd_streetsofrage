; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003CE0: 003CE0-003CFC (confirmed: executed in the CDL runs)

sub_003CE0:
		rts
loc_003CE2:
		move.l  $0024(a0),d5
		bpl.s   loc_003D34
		moveq.l #$00,d1
		moveq.l #$00,d2
		moveq.l #$C0,d3
		jsr     sub_00AD30(pc)
		add.w   d7,d7
		move.w  jtbl_003CFC(pc,d7.w),d7
		jmp     jtbl_003CFC(pc,d7.w)
