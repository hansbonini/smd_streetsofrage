; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018C22: 018C22-018C34 (confirmed: executed in the CDL runs)

sub_018C22:
		lea     jtbl_018C34(pc),a5
loc_018C26:
		move.w  $0000(a1),d0
		add.w   d0,d0
		move.w  $00(a5,d0.w),d0
		jmp     $00(a5,d0.w)
