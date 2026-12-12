; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00693C: 00693C-006948 (confirmed: executed in the CDL runs)

sub_00693C:
		moveq.l #$01,d1
		lea     (SpriteMap_06F2C0).l,a1
		jmp     loc_0069A6(pc)
