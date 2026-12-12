; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011A36: 011A36-011A5C (confirmed: executed in the CDL runs)

sub_011A36:
		tst.b   ($FF2A).w
		beq.s   loc_011A4E
		subq.w  #$0001,($FB52).w
		bne.s   loc_011A4E
		move.w  #$0040,($FB0C).w
		move.b  #$01,($FA71).w
loc_011A4E:
		rts
loc_011A50:
		move.w  ($FB48).w,d0
		move.w  jtbl_011A5C(pc,d0.w),d0
		jmp     jtbl_011A5C(pc,d0.w)
