; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C31E: 00C31E-00C336 (traced: reached by the static sweep)

sub_00C31E:
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$82,$0000(a1)
		move.b  d7,$0059(a1)
		move.w  #$006C,$0066(a1)
		rts
