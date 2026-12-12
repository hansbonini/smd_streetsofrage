; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019AD6: 019AD6-019AF4 (confirmed: executed in the CDL runs)

sub_019AD6:
		lea     ($E000).w,a1
		lea     ($00FF0000).l,a2
		lea     ($EA00).w,a3
		bsr.s   sub_019AF4
		lea     ($E100).w,a1
		lea     ($00FF2000).l,a2
		lea     ($EB20).w,a3
