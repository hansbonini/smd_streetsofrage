; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A240: 00A240-00A2EC (confirmed: executed in the CDL runs)

sub_00A240:
		cmp.b   $004B(a0),d1
		beq.s   loc_00A250
		move.b  d1,$004B(a0)
		moveq.l #$10,d0
		jsr     sub_00969E(pc)
loc_00A250:
		lea     data_00A3E8(pc),a2
		movea.w $003E(a0),a1
		cmpi.b  #$08,$007D(a1)
		bne.s   loc_00A264
		lea     data_00A400(pc),a2
loc_00A264:
		jsr     sub_00A378(pc)
		bmi.s   loc_00A26C
		rts
loc_00A26C:
		move.l  #$00058000,d0
		move.l  #$FFFA0000,d1
		movea.w $003E(a0),a1
		cmpi.b  #$02,$0050(a1)
		bne.s   loc_00A290
		move.l  #$00098000,d0
		move.l  #$FFFB0000,d1
loc_00A290:
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_00A2A4
		move.l  #$00078000,d0
		move.l  #$FFF80000,d1
loc_00A2A4:
		move.l  d0,$001C(a0)
		move.l  d1,$0024(a0)
		btst.b  #$01,$0009(a0)
		beq.s   loc_00A2B8
		neg.l   $001C(a0)
loc_00A2B8:
		move.b  #$01,$000A(a0)
		moveq.l #$00,d0
		subq.w  #$0004,$0032(a0)
		move.b  #$07,$0050(a0)
		jsr     sub_0095CE(pc)
		bclr.b  #$02,$0001(a0)
		move.w  #$0300,$0030(a0)
		clr.b   $004B(a0)
		bset.b  #$00,$0031(a0)
		move.b  #$01,$004A(a0)
		rts
