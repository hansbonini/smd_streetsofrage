; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072FE4: 072FE4-07302E (confirmed: executed in the CDL runs)

sub_072FE4:
		move.b  #$27,d0
		move.b  #$00,d1
		jsr     sub_073286(pc)
		lea     ($00FFF1F0).l,a5
		exg.l   a5,a3
		moveq.l #$01,d7
loc_072FFA:
		tst.w   (a3)
		bpl.s   loc_07300A
		move.b  #$00,(a3)
		jsr     sub_0731DE(pc)
		jsr     sub_0730BA(pc)
loc_07300A:
		adda.w  #$0030,a3
		dbf     d7,loc_072FFA
		exg.l   a5,a3
		move.b  #$00,($00FFF000).l
		move.b  #$00,($00FFF001).l
		move.b  #$80,($00FFF009).l
		rts
