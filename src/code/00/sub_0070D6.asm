; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0070D6: 0070D6-007104 (confirmed: executed in the CDL runs)

sub_0070D6:
		ori.b   #$40,$0001(a0)
		lea     (SpriteMap_06D628).l,a1
		moveq.l #$00,d1
		tst.b   $000B(a0)
		beq.s   loc_0070F4
		move.b  #$01,$0030(a0)
		jmp     sub_00B1DA(pc)
loc_0070F4:
		ori.b   #$01,$003A(a0)
		move.w  #$00A0,$0018(a0)
		jmp     loc_006AC4(pc)
