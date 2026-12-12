; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007382: 007382-007392 (traced: reached by the static sweep)

sub_007382:
		move.w  #$00A0,$0018(a0)
		lea     (SpriteMap_06DB60).l,a1
		jmp     sub_006ABC(pc)
