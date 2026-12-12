; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073102: 073102-073142 (confirmed: executed in the CDL runs)

sub_073102:
		jsr     sub_073298(pc)
		move.b  #$28,d0
		move.b  $0001(a3),d1
		jsr     sub_073206(pc)
		moveq.l #$03,d4
		moveq.l #$40,d3
		moveq.l #$7F,d1
loc_073118:
		move.b  d3,d0
		jsr     sub_0731FA(pc)
		addq.b  #$04,d3
		dbf     d4,loc_073118
		moveq.l #$03,d4
		move.b  #$80,d3
		moveq.l #$0F,d1
loc_07312C:
		move.b  d3,d0
		jsr     sub_0731FA(pc)
		addq.b  #$04,d3
		dbf     d4,loc_07312C
		move.w  #$0000,($00A11100).l
		rts
