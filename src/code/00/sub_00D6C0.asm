; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D6C0: 00D6C0-00D76A (confirmed: executed in the CDL runs)

sub_00D6C0:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00D6FC
		jsr     sub_0096EC(pc)
		beq.w   loc_00D768
		bset.b  #$03,$0048(a0)
		bne.s   loc_00D6E2
		moveq.l #$08,d0
		jsr     sub_00D64C(pc)
		bne.w   loc_00D768
loc_00D6E2:
		moveq.l #$38,d0
		jsr     sub_0096C0(pc)
		move.w  #$0500,d6
		jsr     sub_0097FE(pc)
		bset.b  #$02,$0001(a0)
		jsr     sub_0092AC(pc)
		bne.s   loc_00D768
loc_00D6FC:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00D768
		beq.s   loc_00D70A
		move.b  #$01,$007D(a1)
loc_00D70A:
		btst.b  #$01,$0031(a0)
		bne.s   loc_00D73E
		movea.w $0042(a0),a1
		move.w  $0010(a1),d0
		tst.w   $001C(a0)
		bpl.s   loc_00D728
		cmp.w   $0010(a0),d0
		bgt.s   loc_00D732
		bra.s   loc_00D72E
loc_00D728:
		cmp.w   $0010(a0),d0
		blt.s   loc_00D732
loc_00D72E:
		jmp     sub_009E68(pc)
loc_00D732:
		bset.b  #$01,$0031(a0)
		move.w  #$0606,$000C(a0)
loc_00D73E:
		move.l  #$00003000,d0
		move.l  $001C(a0),d1
		bmi.s   loc_00D74C
		neg.l   d0
loc_00D74C:
		add.l   d0,d1
		move.l  d1,$001C(a0)
		bpl.s   loc_00D756
		neg.l   d1
loc_00D756:
		swap    d1
		cmpi.b  #$01,d1
		blt.s   loc_00D762
		jmp     sub_009E68(pc)
loc_00D762:
		move.w  #$0800,$0030(a0)
loc_00D768:
		rts
