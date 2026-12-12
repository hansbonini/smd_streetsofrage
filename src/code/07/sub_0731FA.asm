; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0731FA: 0731FA-073206 (confirmed: executed in the CDL runs)

sub_0731FA:
		btst.b  #$02,$0001(a3)
		bne.s   loc_073234
		add.b   $0001(a3),d0
