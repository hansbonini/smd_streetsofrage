; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00691A: 00691A-006926 (confirmed: executed in the CDL runs)

sub_00691A:
		moveq.l #$05,d1
		lea     (SpriteMap_07223C).l,a1
		jmp     loc_0069A6(pc)
