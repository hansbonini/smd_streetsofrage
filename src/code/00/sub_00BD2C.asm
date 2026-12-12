; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BD2C: 00BD2C-00BD42 (traced: reached by the static sweep)

sub_00BD2C:
		ori.b   #$01,$0001(a0)
		move.w  #$00C8,$0054(a0)
		move.b  #$01,$0030(a0)
		jmp     loc_00BE44(pc)
