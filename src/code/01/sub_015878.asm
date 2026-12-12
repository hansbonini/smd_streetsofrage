; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015878: 015878-015888 (traced: reached by the static sweep)

sub_015878:
		tst.b   $0060(a0)
		bne.s   loc_01589C
		bset.l  #$01,d0
		bra.s   loc_01589C
loc_015884:
		addq.w  #$0004,a7
		bra.s   sub_01588A
