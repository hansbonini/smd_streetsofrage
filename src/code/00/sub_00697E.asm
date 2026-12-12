; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00697E: 00697E-006988 (traced: reached by the static sweep)

sub_00697E:
		moveq.l #$03,d1
		lea     (SpriteMap_06F2E0).l,a1
		bra.s   loc_0069A6
