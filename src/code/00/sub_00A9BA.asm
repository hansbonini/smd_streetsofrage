; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A9BA: 00A9BA-00A9C8 (confirmed: executed in the CDL runs)

sub_00A9BA:
		bsr.s   sub_00AA22
		beq.s   sub_00AA20
		add.w   d7,d7
		move.w  jtbl_00A9C8(pc,d7.w),d7
		jmp     jtbl_00A9C8(pc,d7.w)
