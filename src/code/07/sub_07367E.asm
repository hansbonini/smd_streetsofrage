; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07367E: 07367E-0736DA (confirmed: executed in the CDL runs)

sub_07367E:
		ext.w   d0
		subq.b  #$01,d0
		bmi.s   loc_07368C
		moveq.l #$19,d1
loc_073686:
		adda.l  d1,a0
		dbf     d0,loc_073686
loc_07368C:
		btst.b  #$00,$0000(a3)
		bne.w   loc_073726
		btst.b  #$07,$0000(a3)
		beq.w   loc_073726
		jsr     sub_073298(pc)
		moveq.l #$17,d5
		move.b  #$30,d7
loc_0736AA:
		move.b  d7,d0
		move.b  (a0)+,d1
		jsr     sub_0731FA(pc)
		addq.b  #$04,d7
		dbf     d5,loc_0736AA
		move.b  (a0),d1
		move.b  d1,$001B(a3)
		move.b  #$B0,d0
		jsr     sub_0731FA(pc)
		move.b  $0014(a3),d1
		move.b  #$B4,d0
		jsr     sub_0731FA(pc)
		move.w  #$0000,($00A11100).l
