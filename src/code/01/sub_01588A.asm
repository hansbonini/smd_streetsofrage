; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01588A: 01588A-015898 (traced: reached by the static sweep)

sub_01588A:
		tst.b   $0060(a0)
		beq.s   loc_01589C
		bset.l  #$01,d0
		bra.s   loc_01589C
loc_015896:
		addq.w  #$0004,a7
