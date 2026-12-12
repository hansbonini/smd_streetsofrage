; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005C1E: 005C1E-005C36 (confirmed: executed in the CDL runs)

sub_005C1E:
		lea     jtbl_005C36(pc),a1
loc_005C22:
		ori.b   #$80,$0001(a0)
loc_005C28:
		jsr     sub_00B186(pc)
		jsr     sub_006A66(pc)
		clr.b   $007C(a0)
		rts
