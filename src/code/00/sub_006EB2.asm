; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006EB2: 006EB2-006EC2 (confirmed: executed in the CDL runs)

sub_006EB2:
		ori.b   #$4B,$0001(a0)
		lea     (SpriteMap_06D32E).l,a1
		jmp     loc_006AC2(pc)
