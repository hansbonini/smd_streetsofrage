; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B736: 00B736-00B748 (confirmed: executed in the CDL runs)

sub_00B736:
		lea     (Palettes_03F29C).l,a6
		add.w   d0,d0
		move.w  $00(a6,d0.w),d0
		lea     $00(a6,d0.w),a6
		rts
