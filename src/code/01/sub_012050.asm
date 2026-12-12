; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012050: 012050-01206C (traced: reached by the static sweep)

sub_012050:
		lea     ($B800).w,a1
		cmpi.b  #$01,($FF18).w
		beq.s   loc_012060
		lea     ($B880).w,a1
loc_012060:
		andi.b  #$d7,$0059(a1)
		addq.w  #$0001,($DE04).w
		rts
