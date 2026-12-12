; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016294: 016294-0162A4 (traced: reached by the static sweep)

sub_016294:
		clr.b   $0079(a0)
		tst.b   $0066(a0)
		beq.s   loc_0162EA
		movea.w $0064(a0),a1
		rts
