; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011C22: 011C22-011C2E (traced: reached by the static sweep)

sub_011C22:
		subq.w  #$0001,($DE0C).w
		bne.s   loc_011C2C
		addq.w  #$0001,($DE04).w
loc_011C2C:
		rts
