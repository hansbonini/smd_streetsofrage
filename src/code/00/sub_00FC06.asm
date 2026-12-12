; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00FC06: 00FC06-00FC14 (traced: reached by the static sweep)

sub_00FC06:
		cmpi.w  #$0050,d1
		bcc.s   loc_00FBDC
		move.w  #$0C00,$0030(a0)
		rts
