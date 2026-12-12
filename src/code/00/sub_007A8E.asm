; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007A8E: 007A8E-007AA4 (traced: reached by the static sweep)

sub_007A8E:
		move.w  #$0040,$0018(a0)
		move.b  #$14,$0034(a0)
		lea     (SpriteMap_06E4A0).l,a1
		jmp     sub_006ABC(pc)
