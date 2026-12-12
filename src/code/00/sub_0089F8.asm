; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0089F8: 0089F8-008A0C (traced: reached by the static sweep)

sub_0089F8:
		move.w  #$0EEE,($F462).w
		move.b  #$01,($FA01).w
		lea     data_0089A8(pc),a1
		jmp     sub_0088F2(pc)
