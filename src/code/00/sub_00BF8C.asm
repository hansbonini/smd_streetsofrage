; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BF8C: 00BF8C-00BFAE (traced: reached by the static sweep)

sub_00BF8C:
		ori.b   #$01,$0001(a0)
		move.w  #$0888,($F418).w
		move.w  #$0EEE,($F402).w
		move.b  #$01,($FA01).w
		move.b  #$01,$0030(a0)
		jmp     loc_00C0BC(pc)
