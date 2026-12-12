; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0051CC: 0051CC-0051D6 (confirmed: executed in the CDL runs)

sub_0051CC:
		lea     ($B800).w,a0
		bsr.s   sub_0051D6
		lea     ($B880).w,a0
