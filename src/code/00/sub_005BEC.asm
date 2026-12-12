; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005BEC: 005BEC-005BF8 (confirmed: executed in the CDL runs)

sub_005BEC:
		cmpi.b  #$03,$000A(a0)
		bcc.s   loc_005BF6
		rts
loc_005BF6:
		bsr.s   sub_005BE2
