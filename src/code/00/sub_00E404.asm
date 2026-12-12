; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E404: 00E404-00E47E (confirmed: executed in the CDL runs)

sub_00E404:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E42C
		moveq.l #$20,d0
		tst.b   $0040(a0)
		beq.s   loc_00E416
		moveq.l #$24,d0
loc_00E416:
		jsr     sub_0096C0(pc)
		move.b  #$01,$000A(a0)
		move.b  #$10,$0050(a0)
		bclr.b  #$02,$0001(a0)
loc_00E42C:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00E474
		jsr     sub_0092D0(pc)
		beq.s   loc_00E474
		subq.b  #$01,$0050(a0)
		bne.s   loc_00E474
		movea.w $0042(a0),a1
		move.w  $0014(a0),d0
		move.w  $0014(a1),d1
		addi.w  #$0010,d0
		subi.w  #$0010,d1
		cmp.w   d0,d1
		bgt.s   loc_00E462
		subi.w  #$0020,d0
		addi.w  #$0020,d1
		cmp.w   d0,d1
		bgt.s   loc_00E476
loc_00E462:
		neg.w   $0068(a0)
		btst.b  #$00,$0010(a0)
		beq.s   loc_00E476
		move.w  #$0700,$0030(a0)
loc_00E474:
		rts
loc_00E476:
		move.w  #$0C00,$0030(a0)
		rts
