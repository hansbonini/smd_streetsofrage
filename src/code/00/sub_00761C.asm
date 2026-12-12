; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00761C: 00761C-00763C (confirmed: executed in the CDL runs)

sub_00761C:
		move.w  #$0080,$0018(a0)
		lea     (SpriteMap_06EDC2).l,a1
		move.b  $0040(a0),d0
		beq.w   sub_006ABC
		ori.b   #$C0,$0001(a0)
		moveq.l #$00,d1
		jmp     sub_00B1DA(pc)
