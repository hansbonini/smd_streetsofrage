; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019CBC: 019CBC-019CC6 (confirmed: executed in the CDL runs)

sub_019CBC:
		lea     ($E000).w,a1
		bsr.s   sub_019CC6
		lea     ($E100).w,a1
