; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007F30: 007F30-007F50 (confirmed: executed in the CDL runs)

sub_007F30:
		move.l  #$50000003,($00C00004).l
loc_007F3A:
		lea     ($00C00000).l,a1
		moveq.l #$00,d1
		moveq.l #$1F,d7
loc_007F44:
		jsr     (sub_010412).l
		dbf     d7,loc_007F44
		rts
