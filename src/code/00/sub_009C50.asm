; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009C50: 009C50-009CFC (confirmed: executed in the CDL runs)

sub_009C50:
		bset.b  #$01,$0031(a0)
		bne.s   loc_009C92
		subq.w  #$0002,$0018(a0)
		bclr.b  #$02,$0001(a0)
		moveq.l #$04,d0
		jsr     sub_00969E(pc)
		cmpi.l  #SpriteMap_02402C,$0004(a0)
		bne.s   loc_009C7E
		moveq.l #$10,d0
		jsr     sub_00969E(pc)
		move.b  #$02,$000A(a0)
loc_009C7E:
		move.w  #$FFF8,$0024(a0)
		btst.b  #$00,($FB09).w
		bne.s   loc_009C92
		move.w  #$FFF5,$0024(a0)
loc_009C92:
		jsr     sub_00AA22(pc)
		beq.s   loc_009CAE
		cmpi.b  #$03,d7
		beq.s   loc_009CDA
		bset.b  #$05,$0031(a0)
		bne.s   loc_009CB4
		bclr.b  #$00,$0037(a0)
		bne.s   loc_009CE2
loc_009CAE:
		bclr.b  #$05,$0031(a0)
loc_009CB4:
		jsr     sub_00973E(pc)
		beq.s   loc_009CD8
		move.b  #$0C,$0050(a0)
		move.b  #$00,$004A(a0)
		moveq.l #$10,d0
		jsr     sub_00969E(pc)
		move.b  #$02,$000A(a0)
		bset.b  #$03,$0031(a0)
loc_009CD8:
		rts
loc_009CDA:
		move.w  #$0500,$0030(a0)
		rts
loc_009CE2:
		move.w  #$0001,$0024(a0)
		move.w  #$0300,$0030(a0)
		bset.b  #$00,$0031(a0)
		move.b  #$02,$004A(a0)
		rts
