; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011B12: 011B12-011B44 (confirmed: executed in the CDL runs)

sub_011B12:
		move.w  #$0003,($FB3E).w
		tst.b   ($FA43).w
		bne.s   loc_011B3C
		move.w  ($FF02).w,d0
		btst.b  #$06,($FA05).w
		bne.s   loc_011B32
		move.b  data_011B44(pc,d0.w),($F00A).w
		rts
loc_011B32:
		moveq.l #$90,d7
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_011B3E
loc_011B3C:
		moveq.l #$87,d7
loc_011B3E:
		move.b  d7,($F00A).w
		rts
