; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E124: 00E124-00E190 (confirmed: executed in the CDL runs)

sub_00E124:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E15E
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		bset.b  #$02,$0001(a0)
		move.w  #$0301,$000C(a0)
		bclr.b  #$00,$0048(a0)
		move.b  #$30,$0050(a0)
		move.w  #$0480,$0064(a0)
		btst.b  #$05,$0040(a0)
		beq.s   loc_00E15E
		move.w  #$0300,$0064(a0)
loc_00E15E:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00E17E
		subq.b  #$01,$0050(a0)
		beq.s   loc_00E180
		moveq.l #$20,d1
		jsr     sub_009648(pc)
		jsr     sub_009604(pc)
		bne.s   loc_00E188
		jsr     sub_009E68(pc)
		jsr     sub_00E102(pc)
loc_00E17E:
		rts
loc_00E180:
		move.w  #$0100,$0030(a0)
		rts
loc_00E188:
		move.w  #$0700,$0030(a0)
		rts
