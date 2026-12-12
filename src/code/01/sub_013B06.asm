; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013B06: 013B06-013B22 (traced: reached by the static sweep)

sub_013B06:
		jsr     sub_014072(pc)
		neg.l   $001C(a0)
		move.l  #$00000000,$0020(a0)
		move.w  #$0028,$0054(a0)
		move.b  #$01,$005B(a0)
