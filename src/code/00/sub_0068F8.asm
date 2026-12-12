; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0068F8: 0068F8-006904 (confirmed: executed in the CDL runs)

sub_0068F8:
		moveq.l #$04,d1
		lea     (SpriteMap_07222C).l,a1
		jmp     loc_0069A6(pc)
