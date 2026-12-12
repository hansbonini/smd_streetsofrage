; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01A0B4: 01A0B4-01A0D6 (confirmed: executed in the CDL runs)

sub_01A0B4:
		lea     ($B800).w,a1
		move.l  #$70000082,d7
		move.l  #$74000082,d6
		bsr.s   sub_01A0D6
		lea     ($B880).w,a1
		move.l  #$78000082,d7
		move.l  #$7C000082,d6
