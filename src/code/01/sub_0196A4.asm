; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0196A4: 0196A4-0196B2 (confirmed: executed in the CDL runs)

sub_0196A4:
		move.w  ($E000).w,d0
		add.w   d0,d0
		move.w  jtbl_0196B2(pc,d0.w),d0
		jmp     jtbl_0196B2(pc,d0.w)
