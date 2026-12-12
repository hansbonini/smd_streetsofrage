; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01566E: 01566E-01569C (traced: reached by the static sweep)

sub_01566E:
		jsr     sub_012A4E(pc)
		move.w  d7,d6
		swap    d7
		move.w  $001C(a0),d0
		move.w  $0020(a0),d1
		eor.w   d6,d0
		btst.l  #$0F,d0
		beq.s   loc_01568E
		neg.l   $001C(a0)
		jsr     sub_0156E0(pc)
loc_01568E:
		eor.w   d7,d1
		btst.l  #$0F,d1
		beq.s   loc_01569A
		neg.l   $0020(a0)
loc_01569A:
		rts
