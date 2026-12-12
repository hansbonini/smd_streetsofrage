; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00ED44: 00ED44-00EDD8 (confirmed: executed in the CDL runs)

sub_00ED44:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00ED78
		jsr     sub_0092AC(pc)
		bne.s   loc_00EDCE
		bset.b  #$02,$0001(a0)
		move.b  #$01,$000D(a0)
		move.l  #$00040000,d0
		movea.w $0042(a0),a1
		move.w  $0014(a1),d1
		cmp.w   $0014(a0),d1
		bcc.s   loc_00ED74
		neg.l   d0
loc_00ED74:
		move.l  d0,$0020(a0)
loc_00ED78:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00EDCE
		jsr     sub_009E4C(pc)
		movea.w $0042(a0),a1
		move.w  $0014(a1),d1
		tst.w   $0020(a0)
		bmi.s   loc_00ED9A
		cmp.w   $0014(a0),d1
		bcs.s   loc_00EDA4
		jmp     sub_009FE6(pc)
loc_00ED9A:
		cmp.w   $0014(a0),d1
		bcc.s   loc_00EDA4
		jmp     sub_009FE6(pc)
loc_00EDA4:
		jsr     sub_0104D8(pc)
		andi.b  #$07,d0
		beq.s   loc_00EDD0
		move.w  $0010(a1),d1
		sub.w   $0010(a0),d1
		bpl.s   loc_00EDBA
		neg.w   d1
loc_00EDBA:
		cmpi.w  #$0060,d1
		bcc.s   loc_00EDC8
		move.w  #$0E00,$0030(a0)
		rts
loc_00EDC8:
		move.w  #$0B00,$0030(a0)
loc_00EDCE:
		rts
loc_00EDD0:
		move.w  #$0F00,$0030(a0)
		rts
