; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016C60: 016C60-016C6E (traced: reached by the static sweep)

sub_016C60:
		movea.w $006E(a0),a1
		cmpi.b  #$02,$0030(a1)
		bne.w   loc_0171F6
