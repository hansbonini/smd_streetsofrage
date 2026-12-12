; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072C64: 072C64-072C74 (confirmed: executed in the CDL runs)

sub_072C64:
		move.w  $0010(a3),d4
		btst.b  #$03,(a3)
		beq.s   loc_072C78
		btst.b  #$05,(a3)
		beq.s   loc_072C78
