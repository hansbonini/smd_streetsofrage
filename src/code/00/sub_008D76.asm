; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008D76: 008D76-008D82 (traced: reached by the static sweep)

sub_008D76:
		move.w  #$0404,($F91C).w
		addq.w  #$0002,($F910).w
		rts
