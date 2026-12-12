; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007A62: 007A62-007A6C (traced: reached by the static sweep)

sub_007A62:
		subq.b  #$01,$0047(a0)
		beq.w   sub_006C6E
		rts
