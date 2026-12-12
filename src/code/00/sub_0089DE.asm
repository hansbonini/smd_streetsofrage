; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0089DE: 0089DE-0089F2 (traced: reached by the static sweep)

sub_0089DE:
		move.w  #$0EEE,($F462).w
		move.b  #$01,($FA01).w
		lea     data_00898E(pc),a1
		jmp     sub_0088DE(pc)
