; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0077EC: 0077EC-0077FC (traced: reached by the static sweep)

sub_0077EC:
		lea     (SpriteMap_06EDBC).l,a1
		jsr     sub_006ABC(pc)
		moveq.l #$C2,d7
		jsr     sub_006ACA(pc)
