; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000436: 000436-00044C (confirmed: executed in the CDL runs)

sub_000436:
		tst.b   ($FA1A).w
		bne.s   loc_00044A
		moveq.l #$00,d0
		move.b  ($FB15).w,d0
		move.w  jtbl_00044C(pc,d0.w),d0
		jmp     jtbl_00044C(pc,d0.w)
loc_00044A:
		rts
