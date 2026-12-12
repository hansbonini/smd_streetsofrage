; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00695E: 00695E-006968 (traced: reached by the static sweep)

sub_00695E:
		moveq.l #$02,d1
		lea     (SpriteMap_06F2D0).l,a1
		bra.s   loc_0069A6
