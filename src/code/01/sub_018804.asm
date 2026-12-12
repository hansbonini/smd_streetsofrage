; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018804: 018804-018810 (traced: reached by the static sweep)

sub_018804:
		lea     ($FF0C).w,a6
		moveq.l #$01,d7
		jsr     sub_010DA6(pc)
		bra.s   sub_01881C
