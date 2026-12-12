; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0189A4: 0189A4-0189BC (traced: reached by the static sweep)

sub_0189A4:
		movea.l a4,a6
		move.w  #$0004,ccr
		abcd.b  -(a5),-(a6)
		abcd.b  -(a5),-(a6)
		abcd.b  -(a5),-(a6)
		bcc.s   loc_0189BA
		move.l  #$00999900,-$0001(a6)
loc_0189BA:
		rts
