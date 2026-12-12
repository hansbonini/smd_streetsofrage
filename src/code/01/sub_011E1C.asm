; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011E1C: 011E1C-011E28 (traced: reached by the static sweep)

sub_011E1C:
		move.b  #$01,($DE0E).w
		addq.w  #$0001,($DE04).w
		rts
