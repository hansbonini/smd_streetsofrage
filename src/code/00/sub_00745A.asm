; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00745A: 00745A-00746A (traced: reached by the static sweep)

sub_00745A:
		move.w  #$00A0,$0018(a0)
		lea     (SpriteMap_06DB94).l,a1
		jmp     sub_006ABC(pc)
