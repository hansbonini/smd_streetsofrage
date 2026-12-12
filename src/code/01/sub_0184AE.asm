; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0184AE: 0184AE-0184C8 (traced: reached by the static sweep)

sub_0184AE:
		lea     data_01859C(pc),a1
		bsr.s   sub_018532
		lea     ($FC45).w,a6
		bsr.s   sub_018500
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_0184C6
		addq.w  #$0006,($FB4C).w
loc_0184C6:
		rts
