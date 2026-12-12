; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0116DC: 0116DC-011708 (confirmed: executed in the CDL runs)

sub_0116DC:
		subq.b  #$01,(a1)
		bne.s   loc_011706
		move.b  #$08,(a1)+
		lea     data_011754(pc),a3
		bchg.b  #$00,(a1)
		beq.s   loc_0116F2
		lea     data_011764(pc),a3
loc_0116F2:
		move.w  #$06D7,d2
		move.w  d2,-$003A(a2)
		bsr.s   sub_011708
		move.w  d2,(a2)+
		bsr.s   sub_011708
		move.w  d2,(a2)+
		move.w  d2,(a2)+
		move.w  d2,(a2)+
loc_011706:
		rts
