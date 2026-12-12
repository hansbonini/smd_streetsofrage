; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D9BC: 00D9BC-00DA10 (confirmed: executed in the CDL runs)

sub_00D9BC:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00D9E8
		jsr     sub_0096EC(pc)
		beq.s   loc_00DA06
		bset.b  #$02,$0001(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.w  #$0200,$0064(a0)
		move.b  #$01,$000D(a0)
		move.b  #$50,$0050(a0)
loc_00D9E8:
		subq.b  #$01,$0050(a0)
		beq.s   loc_00DA08
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00DA06
		jsr     sub_009654(pc)
		jsr     sub_009E4C(pc)
		jsr     sub_009604(pc)
		bne.s   loc_00DA08
		jmp     sub_009E68(pc)
loc_00DA06:
		rts
loc_00DA08:
		move.w  #$0C00,$0030(a0)
		rts
