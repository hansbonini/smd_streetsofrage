; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0184DC: 0184DC-0184F6 (traced: reached by the static sweep)

sub_0184DC:
		lea     data_0185D4(pc),a1
		bsr.s   sub_018532
		lea     ($FC49).w,a6
		bsr.s   sub_018500
		btst.b  #$01,($FF18).w
		bne.s   loc_0184F4
		addq.w  #$0002,($FB4C).w
loc_0184F4:
		rts
