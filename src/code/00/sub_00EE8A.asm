; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00EE8A: 00EE8A-00EF0A (confirmed: executed in the CDL runs)

sub_00EE8A:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00EED6
		moveq.l #$a0,d7
		jsr     sub_01069E(pc)
		bset.b  #$02,$0001(a0)
		moveq.l #$1C,d0
		jsr     sub_0096C0(pc)
		move.l  #$FFF00000,$0024(a0)
		move.l  #$00050000,d0
		btst.b  #$02,$0031(a0)
		beq.s   loc_00EEC8
		move.l  #$FFF20000,$0024(a0)
		move.l  #$FFFD0000,d0
loc_00EEC8:
		btst.b  #$01,$0009(a0)
		beq.s   loc_00EED2
		neg.l   d0
loc_00EED2:
		move.l  d0,$001C(a0)
loc_00EED6:
		btst.b  #$02,$0001(a0)
		beq.s   loc_00EEEC
		cmpi.b  #$05,$000A(a0)
		bne.s   loc_00EEEC
		bclr.b  #$02,$0001(a0)
loc_00EEEC:
		jsr     sub_009F56(pc)
		jsr     sub_00973E(pc)
		beq.s   loc_00EF08
		moveq.l #$a1,d7
		jsr     sub_01069E(pc)
		moveq.l #$00,d0
		move.l  d0,$0024(a0)
		move.w  #$0E00,$0030(a0)
loc_00EF08:
		rts
