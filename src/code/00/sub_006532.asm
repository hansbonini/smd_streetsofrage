; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006532: 006532-00653E (confirmed: executed in the CDL runs)

sub_006532:
		cmpi.b  #$07,$000A(a0)
		beq.w   sub_005BE2
		rts
