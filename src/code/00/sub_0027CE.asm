; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0027CE: 0027CE-00284A (confirmed: executed in the CDL runs)

sub_0027CE:
		move.w  $0010(a0),d1
		addi.w  #$FFF8,d1
		move.w  d1,d2
		addi.w  #$0010,d2
		move.w  $0014(a0),d3
		addi.w  #$FFF4,d3
		move.w  d3,d4
		addi.w  #$0018,d4
		lea     ($B900).w,a1
		moveq.l #$43,d7
loc_0027F0:
		btst.b  #$00,$003A(a1)
		beq.s   loc_00283E
		move.w  $0010(a0),d0
		btst.b  #$00,$0030(a0)
		beq.s   loc_00280C
		cmp.w   $0010(a1),d0
		bcc.s   loc_002812
		bra.s   loc_00283E
loc_00280C:
		cmp.w   $0010(a1),d0
		bcc.s   loc_00283E
loc_002812:
		move.w  $0010(a1),d0
		addi.w  #$FFE8,d0
		cmp.w   d2,d0
		bgt.s   loc_00283E
		addi.w  #$0030,d0
		cmp.w   d1,d0
		blt.s   loc_00283E
		move.w  $0014(a1),d0
		addi.w  #$FFF6,d0
		cmp.w   d4,d0
		bgt.s   loc_00283E
		addi.w  #$0014,d0
		cmp.w   d3,d0
		blt.s   loc_00283E
		moveq.l #$FF,d7
		rts
loc_00283E:
		lea     $0080(a1),a1
		dbf     d7,loc_0027F0
		moveq.l #$00,d7
		rts
