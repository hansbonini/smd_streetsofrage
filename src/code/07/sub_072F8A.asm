; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072F8A: 072F8A-072FE4 (confirmed: executed in the CDL runs)

sub_072F8A:
		move.b  #$2B,d0
		move.b  #$80,d1
		jsr     sub_073286(pc)
		move.b  #$27,d0
		move.b  #$00,d1
		jsr     sub_073286(pc)
		jsr     sub_073298(pc)
		moveq.l #$02,d6
		move.b  #$B4,d0
		move.b  #$C0,d1
loc_072FB0:
		jsr     sub_073206(pc)
		jsr     sub_07323E(pc)
		addq.b  #$01,d0
		dbf     d6,loc_072FB0
		move.w  #$0000,($00A11100).l
		lea     ($00FFF000).l,a3
		move.w  #$009B,d6
loc_072FD0:
		move.l  #$00000000,(a3)+
		dbf     d6,loc_072FD0
		jsr     sub_073142(pc)
		jsr     sub_0731A2(pc)
		rts
