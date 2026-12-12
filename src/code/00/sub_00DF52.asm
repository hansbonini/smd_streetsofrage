; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00DF52: 00DF52-00E01E (confirmed: executed in the CDL runs)

sub_00DF52:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00DF7A
		jsr     sub_0096EC(pc)
		beq.w   loc_00E002
		bset.b  #$02,$0001(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.w  #$0400,$0064(a0)
		move.b  #$60,$0050(a0)
loc_00DF7A:
		jsr     sub_00A9BA(pc)
		bmi.w   loc_00E002
		move.w  #$0130,d0
		movea.w $0042(a0),a1
		move.w  $0010(a1),d1
		cmp.w   $0010(a0),d1
		blt.s   loc_00DF96
		moveq.l #$10,d0
loc_00DF96:
		add.w   ($E002).w,d0
		move.w  d0,$0060(a0)
		move.w  #$0010,$0062(a0)
		jsr     sub_009E4C(pc)
		jsr     sub_009604(pc)
		beq.s   loc_00E004
		move.b  #$01,$000A(a0)
		move.b  #$01,$000D(a0)
		movea.w $0042(a0),a1
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		bpl.s   loc_00DFCA
		neg.w   d0
loc_00DFCA:
		cmpi.w  #$0058,d0
		bcs.s   loc_00E00E
		move.b  $0030(a1),d0
		bclr.l  #$00,d0
		cmpi.b  #$5C,d0
		beq.s   loc_00E016
		cmpi.b  #$7A,d0
		beq.s   loc_00E016
		cmpi.b  #$04,d0
		beq.s   loc_00E016
		bclr.b  #$02,$0001(a0)
		subq.b  #$01,$0050(a0)
		bne.s   loc_00E002
		move.w  #$0A00,$0030(a0)
		bset.b  #$02,$0031(a0)
loc_00E002:
		rts
loc_00E004:
		bset.b  #$02,$0001(a0)
		jmp     sub_009E68(pc)
loc_00E00E:
		move.w  #$0700,$0030(a0)
		rts
loc_00E016:
		move.w  #$1000,$0030(a0)
		rts
