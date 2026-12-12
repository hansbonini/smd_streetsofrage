; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D856: 00D856-00D8EC (confirmed: executed in the CDL runs)

sub_00D856:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00D86A
		bset.b  #$02,$0001(a0)
		move.w  #$0300,$0064(a0)
loc_00D86A:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00D8CC
		beq.s   loc_00D878
		moveq.l #$a5,d7
		jsr     sub_01069E(pc)
loc_00D878:
		btst.b  #$01,$0031(a0)
		bne.s   loc_00D8A8
		move.w  #$0014,d1
		btst.b  #$01,$0009(a0)
		beq.s   loc_00D890
		move.w  #$0015,d1
loc_00D890:
		jsr     sub_00AD04(pc)
		beq.s   loc_00D8D6
		bset.b  #$01,$0031(a0)
		moveq.l #$2C,d0
		jsr     sub_0096C0(pc)
		move.w  #$0404,$000C(a0)
loc_00D8A8:
		cmpi.b  #$02,$000A(a0)
		bne.s   loc_00D8CC
		move.w  #$0014,d1
		btst.b  #$01,$0009(a0)
		beq.s   loc_00D8C0
		move.w  #$0015,d1
loc_00D8C0:
		jsr     sub_00AD04(pc)
		bne.s   loc_00D8CE
		move.w  #$0100,$0030(a0)
loc_00D8CC:
		rts
loc_00D8CE:
		move.b  #$00,$000A(a0)
		rts
loc_00D8D6:
		moveq.l #$20,d1
		jsr     sub_009648(pc)
		jsr     sub_009604(pc)
		beq.w   sub_009E68
		move.w  #$0700,$0030(a0)
		rts
