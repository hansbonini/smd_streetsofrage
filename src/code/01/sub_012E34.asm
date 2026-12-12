; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012E34: 012E34-012E52 (traced: reached by the static sweep)

sub_012E34:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_012E50
		move.w  #$2130,d1
		moveq.l #$28,d0
		jsr     sub_0140CE(pc)
		andi.b  #$FB,$0001(a0)
		move.b  $005A(a0),$0030(a0)
loc_012E50:
		rts
