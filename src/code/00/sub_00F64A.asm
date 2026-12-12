; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F64A: 00F64A-00F6BC (traced: reached by the static sweep)

sub_00F64A:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F68E
		jsr     sub_0097CE(pc)
		beq.w   loc_00F6B4
		movea.w $0042(a0),a1
		move.w  $0010(a0),d0
		sub.w   $0010(a1),d0
		bpl.s   loc_00F66A
		neg.w   d0
loc_00F66A:
		cmpi.w  #$0040,d0
		bgt.s   loc_00F6AC
		cmpi.w  #$0028,d0
		bgt.s   loc_00F6A4
		move.w  #$0380,$0064(a0)
		moveq.l #$28,d1
		move.w  $0010(a0),d0
		cmp.w   $0010(a1),d0
		bgt.s   loc_00F68A
		moveq.l #$D8,d1
loc_00F68A:
		add.w   d1,$0060(a0)
loc_00F68E:
		jsr     sub_00F7C0(pc)
		bmi.s   loc_00F6A2
		jsr     sub_009604(pc)
		beq.w   sub_009E68
		move.w  #$0900,$0030(a0)
loc_00F6A2:
		rts
loc_00F6A4:
		move.w  #$0100,$0030(a0)
		rts
loc_00F6AC:
		move.w  #$0A00,$0030(a0)
		rts
loc_00F6B4:
		move.w  #$0700,$0030(a0)
		rts
