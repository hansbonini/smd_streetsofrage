; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F55E: 00F55E-00F5F2 (traced: reached by the static sweep)

sub_00F55E:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F5C6
		jsr     sub_0096EC(pc)
		beq.s   loc_00F5E0
		bset.b  #$00,$0052(a0)
		bne.s   loc_00F576
		bsr.s   sub_00F544
loc_00F576:
		jsr     sub_0097CE(pc)
		beq.s   loc_00F5E2
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		bset.b  #$02,$0001(a0)
		move.b  #$01,$000D(a0)
		jsr     sub_0096EC(pc)
		beq.s   loc_00F5E0
		movea.w $0042(a0),a1
		move.w  $0010(a1),$0060(a0)
		move.w  $0014(a1),$0062(a0)
		move.w  #$0200,$0064(a0)
		move.w  #$006C,d0
		move.w  $0010(a0),d1
		cmp.w   $0010(a1),d1
		bgt.s   loc_00F5BC
		move.w  #$FF94,d0
loc_00F5BC:
		add.w   d0,$0060(a0)
		move.b  #$a0,$0050(a0)
loc_00F5C6:
		subq.b  #$01,$0050(a0)
		beq.s   loc_00F5EA
		jsr     sub_00F7C0(pc)
		bmi.s   loc_00F5E0
		jsr     sub_009604(pc)
		beq.w   sub_009E68
		move.w  #$0800,$0030(a0)
loc_00F5E0:
		rts
loc_00F5E2:
		move.w  #$0700,$0030(a0)
		rts
loc_00F5EA:
		move.w  #$0100,$0030(a0)
		rts
