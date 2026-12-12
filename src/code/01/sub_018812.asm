; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018812: 018812-01881C (traced: reached by the static sweep)

sub_018812:
		lea     ($FF14).w,a6
		moveq.l #$01,d7
		jsr     sub_010DA6(pc)
