; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01401E: 01401E-014048 (traced: reached by the static sweep)

sub_01401E:
		jsr     sub_012A4E(pc)
		move.w  d7,d6
		swap    d7
		move.w  $001C(a0),d0
		move.w  $0020(a0),d1
		eor.w   d6,d0
		btst.l  #$0F,d0
		beq.s   loc_01403A
		neg.l   $001C(a0)
loc_01403A:
		eor.w   d7,d1
		btst.l  #$0F,d1
		beq.s   loc_014046
		neg.l   $0020(a0)
loc_014046:
		rts
