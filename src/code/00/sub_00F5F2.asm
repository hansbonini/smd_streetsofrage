; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F5F2: 00F5F2-00F64A (traced: reached by the static sweep)

sub_00F5F2:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F60E
		moveq.l #$08,d0
		movea.w $0042(a0),a1
		cmpi.w  #$0020,$0014(a1)
		bgt.s   loc_00F60A
		moveq.l #$38,d0
loc_00F60A:
		move.w  d0,$0062(a0)
loc_00F60E:
		jsr     sub_00F7C0(pc)
		bmi.s   loc_00F63A
		jsr     sub_009604(pc)
		beq.w   sub_009E68
		bset.b  #$00,$0054(a0)
		bne.s   loc_00F63C
		moveq.l #$28,d1
		movea.w $0042(a0),a1
		move.w  $0010(a1),d0
		cmp.w   $0010(a0),d0
		bgt.s   loc_00F636
		moveq.l #$D8,d1
loc_00F636:
		add.w   d1,$0060(a0)
loc_00F63A:
		rts
loc_00F63C:
		move.b  #$00,$0054(a0)
		move.w  #$0900,$0030(a0)
		rts
