; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00563E: 00563E-00565C (confirmed: executed in the CDL runs)

sub_00563E:
		move.l  #$06D706D7,d1
		lea     ($00FF6032).l,a1
		jsr     (sub_0103FE).l
		lea     ($00FF6082).l,a1
		jmp     (sub_0103FE).l
