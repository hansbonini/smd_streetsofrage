; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009B88: 009B88-009C50 (confirmed: executed in the CDL runs)

sub_009B88:
		bset.b  #$01,$0031(a0)
		bne.s   loc_009B98
		move.b  #$18,$0050(a0)
		bra.s   loc_009BB8
loc_009B98:
		btst.b  #$03,$0031(a0)
		bne.s   loc_009BA6
		bchg.b  #$00,$000A(a0)
loc_009BA6:
		jsr     sub_00AA22(pc)
		beq.s   loc_009C16
		cmpi.b  #$03,d7
		beq.s   loc_009C2E
		cmpi.b  #$05,d7
		beq.s   loc_009C1E
loc_009BB8:
		bset.b  #$05,$0031(a0)
		beq.s   loc_009BC6
		clr.b   $007C(a1)
		bra.s   loc_009C08
loc_009BC6:
		moveq.l #$B2,d7
		jsr     sub_01069E(pc)
		movea.w $003E(a0),a1
		moveq.l #$00,d0
		move.b  $0034(a1),d0
		sub.w   d0,$0032(a0)
		bmi.s   loc_009C36
		bclr.b  #$00,$0037(a0)
		bne.s   loc_009C36
		move.b  $0030(a1),d0
		andi.b  #$FE,d0
		cmpi.b  #$1C,d0
		beq.s   loc_009C3E
		moveq.l #$02,d0
		btst.b  #$01,$0009(a0)
		bne.s   loc_009BFE
		moveq.l #$FE,d0
loc_009BFE:
		add.w   d0,$0010(a0)
		move.b  #$18,$0050(a0)
loc_009C08:
		subq.b  #$01,$0050(a0)
		bne.s   loc_009C14
		move.w  #$0100,$0030(a0)
loc_009C14:
		rts
loc_009C16:
		bclr.b  #$05,$0031(a0)
		bra.s   loc_009C08
loc_009C1E:
		cmpi.b  #$0C,$0000(a1)
		bne.s   loc_009C36
		move.w  #$0400,$0030(a0)
		rts
loc_009C2E:
		move.w  #$0500,$0030(a0)
		rts
loc_009C36:
		move.w  #$0300,$0030(a0)
		rts
loc_009C3E:
		move.b  $0050(a1),d0
		addq.b  #$01,d0
		move.b  d0,$004A(a0)
		bclr.b  #$01,$0031(a0)
		rts
