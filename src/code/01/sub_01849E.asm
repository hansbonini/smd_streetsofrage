; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01849E: 01849E-0184AE (traced: reached by the static sweep)

sub_01849E:
		lea     data_018580(pc),a1
		jsr     sub_018532(pc)
		lea     ($FC41).w,a6
		jmp     sub_018500(pc)
