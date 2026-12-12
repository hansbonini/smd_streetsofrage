; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006E46: 006E46-006E60 (confirmed: executed in the CDL runs)

sub_006E46:
		ori.b   #$40,$0001(a0)
		lea     (SpriteMap_06D32E).l,a1
		moveq.l #$00,d1
		tst.b   $0060(a0)
		bne.w   sub_00B1DA
		jmp     loc_006AC4(pc)
