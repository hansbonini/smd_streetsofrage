; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012A4E: 012A4E-012A78 (traced: reached by the static sweep)

sub_012A4E:
		movea.w $005C(a0),a1
		move.l  #$00010001,d7
		move.l  $0014(a1),d0
		sub.l   $0014(a0),d0
		bpl.s   loc_012A68
		move.w  #$FFFF,d7
		swap    d7
loc_012A68:
		move.l  $0010(a1),d0
		sub.l   $0010(a0),d0
		bpl.s   loc_012A76
		move.w  #$FFFF,d7
loc_012A76:
		rts
