; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E80A: 00E80A-00E8B8 (confirmed: executed in the CDL runs)

sub_00E80A:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E82C
		jsr     sub_0097CE(pc)
		beq.w   loc_00E8B0
		bset.b  #$02,$0001(a0)
		moveq.l #$18,d0
		jsr     sub_0096C0(pc)
		move.b  #$1A,$0050(a0)
loc_00E82C:
		btst.b  #$02,$0031(a0)
		bne.s   loc_00E8A2
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00E8AE
		beq.s   loc_00E842
		move.b  #$01,$007D(a1)
loc_00E842:
		btst.b  #$02,$0001(a0)
		beq.s   loc_00E876
		tst.b   $000A(a0)
		beq.s   loc_00E8AE
		moveq.l #$B3,d7
		jsr     sub_01069E(pc)
		bclr.b  #$02,$0001(a0)
		move.l  #$00070000,d0
		btst.b  #$01,$0009(a0)
		beq.s   loc_00E86C
		neg.l   d0
loc_00E86C:
		move.l  d0,$001C(a0)
		moveq.l #$00,d0
		move.l  d0,$0020(a0)
loc_00E876:
		move.l  #$FFFFD800,d0
		tst.w   $001C(a0)
		bpl.s   loc_00E884
		neg.l   d0
loc_00E884:
		add.l   d0,$001C(a0)
		subq.b  #$01,$0050(a0)
		bne.w   sub_009E68
		bset.b  #$02,$0031(a0)
		move.b  #$08,$0050(a0)
		move.b  #$03,$000A(a0)
loc_00E8A2:
		subq.b  #$01,$0050(a0)
		bne.s   loc_00E8AE
		move.w  #$0100,$0030(a0)
loc_00E8AE:
		rts
loc_00E8B0:
		move.w  #$0700,$0030(a0)
		rts
