; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00EDD8: 00EDD8-00EE8A (confirmed: executed in the CDL runs)

sub_00EDD8:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00EE10
		moveq.l #$a0,d7
		jsr     sub_01069E(pc)
		bset.b  #$02,$0001(a0)
		move.w  #$0018,d0
		jsr     sub_0096C0(pc)
		move.l  #$FFF60000,$0024(a0)
		move.l  #$000A0000,d0
		btst.b  #$01,$0009(a0)
		beq.s   loc_00EE0C
		neg.l   d0
loc_00EE0C:
		move.l  d0,$001C(a0)
loc_00EE10:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00EE60
		beq.s   loc_00EE22
		movea.w $003E(a0),a1
		move.b  #$01,$007D(a1)
loc_00EE22:
		btst.b  #$02,$0001(a0)
		beq.s   loc_00EE38
		cmpi.b  #$01,$000A(a0)
		bne.s   loc_00EE38
		bclr.b  #$02,$0001(a0)
loc_00EE38:
		jsr     sub_009F56(pc)
		jsr     sub_00973E(pc)
		beq.s   loc_00EE5E
		moveq.l #$a1,d7
		jsr     sub_01069E(pc)
		btst.b  #$07,$0031(a0)
		bne.s   loc_00EE58
		move.w  #$0100,$0030(a0)
		rts
loc_00EE58:
		move.w  #$0E00,$0030(a0)
loc_00EE5E:
		rts
loc_00EE60:
		cmpi.b  #$03,$007C(a1)
		bne.s   loc_00EE7C
		move.b  #$00,$007C(a1)
		move.w  #$0B00,$0030(a0)
		bset.b  #$00,$0031(a0)
		bra.s   loc_00EE22
loc_00EE7C:
		move.b  #$02,$007C(a1)
		move.w  #$0300,$0030(a0)
		rts
