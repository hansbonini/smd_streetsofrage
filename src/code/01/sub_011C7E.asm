; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011C7E: 011C7E-011C8A (traced: reached by the static sweep)

sub_011C7E:
		tst.l   ($DCD0).w
		bne.s   loc_011C88
		addq.w  #$0001,($DE04).w
loc_011C88:
		rts
