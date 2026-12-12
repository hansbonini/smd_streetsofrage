; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0017DA: 0017DA-001800 (confirmed: executed in the CDL runs)

sub_0017DA:
		subq.w  #$0001,($F900).w
		bne.s   loc_0017FE
		move.w  #$0008,d0
		bchg.b  #$00,($F903).w
		beq.s   loc_0017F0
		move.w  #$012C,d0
loc_0017F0:
		move.w  d0,($F900).w
		move.w  ($F902).w,d0
		move.b  data_001800(pc,d0.w),($F906).w
loc_0017FE:
		rts
