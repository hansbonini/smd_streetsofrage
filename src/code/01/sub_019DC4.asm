; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019DC4: 019DC4-019DD4 (confirmed: executed in the CDL runs)

sub_019DC4:
		moveq.l #$00,d0
		move.b  ($FA0E).w,d0
		add.w   d0,d0
		move.w  jtbl_019DD4(pc,d0.w),d0
		jmp     jtbl_019DD4(pc,d0.w)
