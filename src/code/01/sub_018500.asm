; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018500: 018500-018516 (traced: reached by the static sweep)

sub_018500:
		tst.l   -$0001(a6)
		bne.s   loc_018508
		rts
loc_018508:
		move.w  #$27DB,d6
loc_01850C:
		lea     -$0014(a4),a4
		bsr.s   sub_018516
		bsr.s   sub_018516
		nop
