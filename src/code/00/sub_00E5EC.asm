; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E5EC: 00E5EC-00E684 (confirmed: executed in the CDL runs)

sub_00E5EC:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E608
		jsr     sub_0097CE(pc)
		beq.w   loc_00E67C
		bclr.b  #$02,$0001(a0)
		move.b  #$18,$0050(a0)
loc_00E608:
		jsr     sub_00E7B0(pc)
		bne.s   loc_00E672
		jsr     sub_0092D0(pc)
		beq.s   loc_00E672
		movea.w $0042(a0),a1
		move.b  $0030(a1),d0
		bclr.l  #$00,d0
		cmpi.b  #$4A,d0
		beq.s   loc_00E67C
		subi.b  #$54,d0
		bmi.s   loc_00E632
		subi.b  #$09,d0
		bmi.s   loc_00E67C
loc_00E632:
		subq.b  #$01,$0050(a0)
		bne.s   loc_00E672
		jsr     sub_0098E8(pc)
		cmpi.l  #$00800000,d0
		bcc.s   loc_00E674
		tst.b   $0040(a0)
		beq.s   loc_00E66C
		movea.w $0042(a0),a2
		move.w  $0014(a2),d0
		subq.w  #$0008,d0
		cmp.w   $0014(a0),d0
		bcc.s   loc_00E66C
		addi.w  #$0010,d0
		cmp.w   $0014(a0),d0
		bcs.s   loc_00E66C
		move.w  #$0B00,$0030(a0)
		rts
loc_00E66C:
		move.w  #$0900,$0030(a0)
loc_00E672:
		rts
loc_00E674:
		move.w  #$0100,$0030(a0)
		rts
loc_00E67C:
		move.w  #$0700,$0030(a0)
		rts
