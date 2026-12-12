; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017DFA: 017DFA-017E22 (traced: reached by the static sweep)

sub_017DFA:
		bsr.s   sub_017E3A
		btst.b  #$01,$0009(a1)
		bne.s   loc_017E0E
		bset.b  #$01,$0009(a0)
		add.l   d1,d0
		bra.s   loc_017E10
loc_017E0E:
		sub.l   d1,d0
loc_017E10:
		move.l  d0,$0010(a0)
		move.l  $0014(a1),$0014(a0)
		move.l  $004C(a0),$0018(a0)
		rts
