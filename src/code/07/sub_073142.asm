; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073142: 073142-0731A2 (confirmed: executed in the CDL runs)

sub_073142:
		moveq.l #$02,d3
		moveq.l #$28,d0
		jsr     sub_073298(pc)
loc_07314A:
		move.b  d3,d1
		jsr     sub_073206(pc)
		addq.b  #$04,d1
		jsr     sub_073206(pc)
		dbf     d3,loc_07314A
		moveq.l #$40,d0
		moveq.l #$7F,d1
		moveq.l #$02,d3
loc_073160:
		moveq.l #$03,d4
loc_073162:
		jsr     sub_073206(pc)
		jsr     sub_07323E(pc)
		addq.w  #$0004,d0
		dbf     d4,loc_073162
		subi.b  #$0F,d0
		dbf     d3,loc_073160
		move.b  #$80,d0
		moveq.l #$0F,d1
		moveq.l #$02,d3
loc_073180:
		moveq.l #$03,d4
loc_073182:
		jsr     sub_073206(pc)
		jsr     sub_07323E(pc)
		addq.w  #$0004,d0
		dbf     d4,loc_073182
		subi.b  #$0F,d0
		dbf     d3,loc_073180
		move.w  #$0000,($00A11100).l
		rts
