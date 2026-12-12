; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003D12: 003D12-003D5C (confirmed: executed in the CDL runs)

sub_003D12:
		tst.b   $0045(a0)
		beq.s   loc_003D32
		btst.b  #$05,$0055(a0)
		beq.s   loc_003D32
		btst.b  #$00,$0054(a0)
		beq.s   loc_003D32
		clr.b   $0045(a0)
		move.b  #$01,$0046(a0)
loc_003D32:
		rts
loc_003D34:
		move.b  $0030(a0),d0
		andi.b  #$FE,d0
		cmpi.b  #$94,d0
		beq.s   loc_003D48
		jsr     sub_00AD2A(pc)
		bra.s   loc_003D52
loc_003D48:
		moveq.l #$00,d1
		moveq.l #$00,d2
		moveq.l #$18,d3
		jsr     sub_00AD30(pc)
loc_003D52:
		add.w   d7,d7
		move.w  jtbl_003D5C(pc,d7.w),d7
		jmp     jtbl_003D5C(pc,d7.w)
