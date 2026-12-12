; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00FBF2: 00FBF2-00FC06 (traced: reached by the static sweep)

sub_00FBF2:
		cmpi.w  #$0054,d1
		bcc.s   loc_00FBDC
		move.w  #$0B00,$0030(a0)
		bset.b  #$07,$0031(a0)
		rts
