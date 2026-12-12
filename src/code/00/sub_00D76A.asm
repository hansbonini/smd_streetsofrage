; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D76A: 00D76A-00D7BE (confirmed: executed in the CDL runs)

sub_00D76A:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00D790
		jsr     sub_0096EC(pc)
		beq.s   loc_00D7B4
		bset.b  #$02,$0001(a0)
		moveq.l #$1C,d0
		jsr     sub_0096C0(pc)
		move.b  #$01,$000D(a0)
		move.w  #$0240,$0064(a0)
loc_00D790:
		btst.b  #$03,$0048(a0)
		bne.s   loc_00D7A0
		moveq.l #$08,d0
		jsr     sub_00D64C(pc)
		bne.s   loc_00D7B4
loc_00D7A0:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00D7B4
		jsr     sub_009654(pc)
		jsr     sub_009604(pc)
		bne.s   loc_00D7B6
		jmp     sub_009E68(pc)
loc_00D7B4:
		rts
loc_00D7B6:
		move.w  #$0800,$0030(a0)
		rts
