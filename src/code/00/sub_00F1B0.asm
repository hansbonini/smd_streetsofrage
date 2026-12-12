; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F1B0: 00F1B0-00F27E (confirmed: executed in the CDL runs)

sub_00F1B0:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F1E6
		jsr     sub_0092AC(pc)
		bne.w   loc_00F27C
		bset.b  #$02,$0001(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		btst.b  #$02,$0031(a0)
		beq.s   loc_00F1E6
		move.w  #$0303,$000C(a0)
		move.b  #$03,$0050(a0)
		move.b  #$50,$0051(a0)
loc_00F1E6:
		jsr     sub_00A9BA(pc)
		beq.s   loc_00F1F6
		bmi.w   loc_00F27C
		move.b  #$01,$007D(a1)
loc_00F1F6:
		subq.b  #$01,$0051(a0)
		beq.s   loc_00F268
		movea.w $0042(a0),a1
		move.b  $0030(a1),d0
		subi.b  #$54,d0
		bmi.s   loc_00F210
		subi.b  #$09,d0
		bmi.s   loc_00F27C
loc_00F210:
		btst.b  #$01,$0031(a0)
		bne.s   loc_00F246
		moveq.l #$22,d1
		btst.b  #$01,$0009(a0)
		beq.s   loc_00F224
		moveq.l #$23,d1
loc_00F224:
		jsr     sub_00AD04(pc)
		bne.s   loc_00F23A
		moveq.l #$38,d1
		jsr     sub_009648(pc)
		jsr     sub_009604(pc)
		beq.w   sub_009E68
		bra.s   loc_00F268
loc_00F23A:
		bset.b  #$01,$0031(a0)
		moveq.l #$14,d0
		jsr     sub_0096C0(pc)
loc_00F246:
		cmpi.b  #$04,$000A(a0)
		bne.s   loc_00F27C
		btst.b  #$02,$0031(a0)
		beq.s   loc_00F268
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		bclr.b  #$01,$0031(a0)
		subq.b  #$01,$0050(a0)
		bne.s   loc_00F27C
loc_00F268:
		move.w  #$0100,$0030(a0)
		btst.b  #$01,$0040(a0)
		beq.s   loc_00F27C
		move.w  #$0700,$0030(a0)
loc_00F27C:
		rts
