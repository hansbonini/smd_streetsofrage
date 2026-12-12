; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E3A0: 00E3A0-00E404 (confirmed: executed in the CDL runs)

sub_00E3A0:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E3CE
		move.w  #$0280,$0064(a0)
		bset.b  #$02,$0001(a0)
		jsr     sub_0096EC(pc)
		beq.s   loc_00E3FA
		moveq.l #$20,d0
		tst.b   $0040(a0)
		beq.s   loc_00E3C4
		moveq.l #$24,d0
loc_00E3C4:
		jsr     sub_0096C0(pc)
		move.b  #$01,$000D(a0)
loc_00E3CE:
		btst.b  #$03,$0048(a0)
		bne.s   loc_00E3E6
		moveq.l #$0A,d0
		tst.b   $0040(a0)
		beq.s   loc_00E3E0
		moveq.l #$0B,d0
loc_00E3E0:
		jsr     sub_00D64C(pc)
		bne.s   loc_00E3FA
loc_00E3E6:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00E3FA
		jsr     sub_009654(pc)
		jsr     sub_009604(pc)
		bne.s   loc_00E3FC
		jmp     sub_009E68(pc)
loc_00E3FA:
		rts
loc_00E3FC:
		move.w  #$0800,$0030(a0)
		rts
