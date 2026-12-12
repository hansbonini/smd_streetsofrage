; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0184C8: 0184C8-0184DC (traced: reached by the static sweep)

sub_0184C8:
		lea     data_0185B8(pc),a1
		bsr.s   sub_018532
		btst.b  #$00,($FF18).w
		bne.s   loc_0184DA
		addq.w  #$0002,($FB4C).w
loc_0184DA:
		rts
