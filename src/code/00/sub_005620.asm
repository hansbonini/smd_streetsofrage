; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005620: 005620-00563E (confirmed: executed in the CDL runs)

sub_005620:
		move.l  #$06D706D7,d1
		lea     ($00FF600A).l,a1
		jsr     (sub_0103FE).l
		lea     ($00FF605A).l,a1
		jmp     (sub_0103FE).l
