; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0040A6: 0040A6-004104 (confirmed: executed in the CDL runs)

sub_0040A6:
		tst.b   ($FA1A).w
		beq.s   loc_004102
		tst.l   $0024(a0)
		bne.s   loc_004102
		btst.b  #$01,$0059(a0)
		bne.s   loc_004102
		move.w  $0010(a0),d0
		move.w  ($E002).w,d1
		addi.w  #$0160,d1
		cmp.w   d1,d0
		bcs.s   loc_004102
		jsr     sub_00AD2A(pc)
		move.w  d6,$0018(a0)
		jsr     sub_00B228(pc)
		andi.b  #$FD,$0059(a0)
		move.b  $0030(a0),d0
		andi.b  #$FE,d0
		cmpi.b  #$04,d0
		bcs.s   loc_004100
		moveq.l #$02,d0
		tst.b   $0060(a0)
		beq.s   loc_0040FA
		moveq.l #$30,d0
		jsr     sub_002DE6(pc)
		bra.s   loc_0040FE
loc_0040FA:
		jsr     sub_002EE8(pc)
loc_0040FE:
		bsr.s   sub_004104
loc_004100:
		moveq.l #$FF,d7
loc_004102:
		rts
