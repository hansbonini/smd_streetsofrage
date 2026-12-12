; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BAB2: 00BAB2-00BACC (confirmed: executed in the CDL runs)

sub_00BAB2:
		add.w   d2,d1
loc_00BAB4:
		movem.l d0,-(a7)
		jsr     sub_00BAFE(pc)
		movem.l (a7)+,d0
		addq.w  #$0002,d0
loc_00BAC2:
		move.w  d0,$0050(a0)
		move.l  a1,$005E(a0)
		rts
