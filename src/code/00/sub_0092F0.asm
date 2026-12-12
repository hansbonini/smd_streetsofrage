; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0092F0: 0092F0-009328 (confirmed: executed in the CDL runs)

sub_0092F0:
		subq.w  #$0001,($FB1E).w
		addq.b  #$01,($FA70).w
		subq.b  #$01,($FA68).w
		bne.s   loc_00930C
		moveq.l #$00,d0
		move.b  d0,($FA61).w
		move.w  d0,($FA62).w
		move.b  d0,($FA64).w
loc_00930C:
		subq.b  #$01,($FA6F).w
		btst.b  #$03,($FA05).w
		beq.s   loc_009326
		tst.w   ($FB1E).w
		bne.s   loc_009326
		clr.b   ($FA05).w
		clr.w   ($FB14).w
loc_009326:
		rts
