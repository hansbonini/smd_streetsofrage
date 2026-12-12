; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011682: 011682-0116DC (confirmed: executed in the CDL runs)

sub_011682:
		tst.b   ($B880).w
		beq.s   loc_011696
		rts
loc_01168A:
		lea     data_01171C(pc),a3
		bchg.b  #$00,($FA22).w
		beq.s   loc_01169A
loc_011696:
		lea     data_011738(pc),a3
loc_01169A:
		lea     ($00FF6038).l,a2
		bsr.s   sub_011708
		addq.w  #$0002,a2
		bsr.s   sub_011708
		addq.w  #$0002,a2
		bsr.s   sub_011708
loc_0116AA:
		tst.b   ($FF22).w
		beq.s   loc_0116C4
		lea     ($FA23).w,a1
		lea     ($00FF605A).l,a2
		jsr     sub_011774(pc)
		jsr     sub_0117BC(pc)
		bsr.s   sub_0116DC
loc_0116C4:
		tst.b   ($FF25).w
		beq.s   loc_011706
		lea     ($FA25).w,a1
		lea     ($00FF608E).l,a2
		jsr     sub_01177A(pc)
		jsr     sub_0117BC(pc)
