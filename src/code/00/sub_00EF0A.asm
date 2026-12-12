; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00EF0A: 00EF0A-00EFB6 (confirmed: executed in the CDL runs)

sub_00EF0A:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00EF30
		bset.b  #$02,$0001(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.w  #$0301,$000C(a0)
		move.b  #$01,$000A(a0)
		move.b  #$80,$0050(a0)
loc_00EF30:
		subq.b  #$01,$0050(a0)
		beq.w   loc_00EFAE
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00EFA4
		moveq.l #$38,d3
		move.w  #$0480,d6
		btst.b  #$01,$0031(a0)
		beq.s   loc_00EF50
		move.w  #$0580,d6
loc_00EF50:
		btst.b  #$05,$0040(a0)
		beq.s   loc_00EF5C
		move.w  #$0300,d6
loc_00EF5C:
		jsr     sub_009800(pc)
		jsr     sub_009E68(pc)
		moveq.l #$06,d1
		btst.b  #$01,$0009(a0)
		beq.s   loc_00EF70
		moveq.l #$07,d1
loc_00EF70:
		jsr     sub_00AD04(pc)
		bne.s   loc_00EFA6
		movea.w $0042(a0),a1
		move.w  $0014(a0),d0
		sub.w   $0014(a1),d0
		bpl.s   loc_00EF86
		neg.w   d0
loc_00EF86:
		cmpi.w  #$0008,d0
		bcc.s   loc_00EFA4
		move.w  $0010(a0),d0
		sub.w   $0010(a1),d0
		bpl.s   loc_00EF98
		neg.w   d0
loc_00EF98:
		cmpi.w  #$0048,d0
		bcc.s   loc_00EFA4
		move.w  #$0D00,$0030(a0)
loc_00EFA4:
		rts
loc_00EFA6:
		move.w  #$0A00,$0030(a0)
		rts
loc_00EFAE:
		move.w  #$0100,$0030(a0)
		rts
