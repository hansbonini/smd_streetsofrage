; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00792E: 00792E-00795A (confirmed: executed in the CDL runs)

sub_00792E:
		lea     (SpriteMap_06E46C).l,a1
		jsr     sub_006ABC(pc)
		move.b  $000B(a0),d0
		beq.s   loc_00794C
		move.w  #$0002,$0008(a0)
		move.b  #$03,$0030(a0)
		rts
loc_00794C:
		ori.b   #$01,$003A(a0)
		move.w  #$00A0,$0018(a0)
		rts
