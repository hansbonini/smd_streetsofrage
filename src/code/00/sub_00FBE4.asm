; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00FBE4: 00FBE4-00FBF2 (traced: reached by the static sweep)

sub_00FBE4:
		cmpi.w  #$0050,d1
		bcc.s   loc_00FBDC
		move.w  #$0900,$0030(a0)
		rts
