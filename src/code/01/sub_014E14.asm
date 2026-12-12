; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014E14: 014E14-014E44 (traced: reached by the static sweep)

sub_014E14:
		move.w  #$23FE,$000E(a0)
		movea.w $0050(a0),a1
		addq.b  #$01,$000A(a1)
		movea.w $005C(a0),a1
		move.b  #$01,$0044(a1)
		bclr.b  #$00,$0030(a1)
		btst.b  #$01,$0009(a0)
		beq.s   loc_014E40
		bset.b  #$00,$0030(a1)
loc_014E40:
		jmp     sub_014E5E(pc)
