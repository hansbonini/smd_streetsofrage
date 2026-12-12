; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018476: 018476-018482 (traced: reached by the static sweep)

sub_018476:
		move.b  #$20,($FB4E).w
		addq.w  #$0002,($FB4C).w
		rts
