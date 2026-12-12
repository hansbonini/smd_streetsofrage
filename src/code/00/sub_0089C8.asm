; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0089C8: 0089C8-0089D4 (traced: reached by the static sweep)

sub_0089C8:
		subq.w  #$0001,($F91C).w
		bne.s   loc_0089D2
		addq.w  #$0002,($F910).w
loc_0089D2:
		rts
