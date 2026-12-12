; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0157A6: 0157A6-0157C2 (traced: reached by the static sweep)

sub_0157A6:
		andi.b  #$DE,$0001(a0)
		ori.b   #$4C,$0001(a0)
		lea     (SpriteMap_034B94).l,a1
		move.w  #$225C,d1
		jmp     (sub_00B1DA).l
