; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012010: 012010-012028 (traced: reached by the static sweep)

sub_012010:
		bset.b  #$01,($DE0E).w
		addq.w  #$0001,($DE04).w
		bclr.b  #$06,($B84B).w
		bclr.b  #$06,($B8CB).w
		rts
