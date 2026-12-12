; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011F10: 011F10-011F1A (traced: reached by the static sweep)

sub_011F10:
		move.w  #$0041,($DE04).w
		clr.b   ($FA79).w
