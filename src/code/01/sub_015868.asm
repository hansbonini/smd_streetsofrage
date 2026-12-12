; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015868: 015868-015878 (traced: reached by the static sweep)

sub_015868:
		moveq.l #$00,d0
loc_01586A:
		btst.b  #$01,$0009(a0)
		beq.s   loc_01589C
		bset.l  #$01,d0
		bra.s   loc_01589C
