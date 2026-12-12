; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0088D2: 0088D2-0088DE (traced: reached by the static sweep)

sub_0088D2:
		jsr     sub_0105CC(pc)
		bne.s   loc_0088DC
		addq.w  #$0002,($F910).w
loc_0088DC:
		rts
