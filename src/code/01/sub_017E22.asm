; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017E22: 017E22-017E3A (traced: reached by the static sweep)

sub_017E22:
		bsr.s   sub_017E3A
		btst.b  #$01,$0009(a1)
		beq.s   loc_017E36
		bset.b  #$01,$0009(a0)
		add.l   d1,d0
		bra.s   loc_017E10
loc_017E36:
		sub.l   d1,d0
		bra.s   loc_017E10
