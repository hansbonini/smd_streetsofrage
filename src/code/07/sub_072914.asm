; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072914: 072914-072A4E (confirmed: executed in the CDL runs)

sub_072914:
		lea     ($00FFF040).l,a3
		tst.b   ($00FFF007).l
		bne.w   loc_072A18
loc_072924:
		tst.b   ($00FFF002).l
		bne.s   loc_072930
		jsr     sub_072D08(pc)
loc_072930:
		jsr     sub_073066(pc)
		tst.b   ($00FFF007).l
		bne.w   loc_0729A2
		move.b  #$00,($00FFF006).l
		move.w  #$0004,d6
		lea     ($00FFF040).l,a3
loc_072950:
		movem.w d6,-(a7)
		btst.b  #$07,(a3)
		beq.w   loc_072960
		jsr     sub_072B08(pc)
loc_072960:
		adda.w  #$0030,a3
		movem.w (a7)+,d6
		dbf     d6,loc_072950
		lea     ($00FFF130).l,a3
		btst.b  #$07,(a3)
		beq.s   loc_07297C
		jsr     sub_072A4E(pc)
loc_07297C:
		lea     ($00FFF160).l,a3
		move.w  #$0002,d6
loc_072986:
		movem.w d6,-(a7)
		btst.b  #$07,$0000(a3)
		beq.s   loc_072996
		jsr     sub_07388C(pc)
loc_072996:
		adda.w  #$0030,a3
		movem.w (a7)+,d6
		dbf     d6,loc_072986
loc_0729A2:
		move.b  #$80,($00FFF006).l
		move.w  #$0001,d6
		lea     ($00FFF1F0).l,a3
loc_0729B4:
		movem.w d6,-(a7)
		btst.b  #$07,(a3)
		beq.s   loc_0729C2
		jsr     sub_072B08(pc)
loc_0729C2:
		adda.w  #$0030,a3
		movem.w (a7)+,d6
		dbf     d6,loc_0729B4
		move.w  #$0001,d6
		lea     ($00FFF2B0).l,a3
loc_0729D8:
		movem.w d6,-(a7)
		btst.b  #$07,(a3)
		beq.s   loc_0729E6
		jsr     sub_07388C(pc)
loc_0729E6:
		adda.w  #$0030,a3
		movem.w (a7)+,d6
		dbf     d6,loc_0729D8
		move.b  #$01,($00FFF006).l
		lea     ($00FFF340).l,a3
		movem.w d6,-(a7)
		btst.b  #$07,(a3)
		beq.s   loc_072A0E
		jsr     sub_072B08(pc)
loc_072A0E:
		adda.w  #$0030,a3
		movem.w (a7)+,d6
		rts
loc_072A18:
		bmi.w   loc_072A44
		jsr     sub_073298(pc)
		moveq.l #$02,d7
		moveq.l #$28,d0
loc_072A24:
		move.b  d7,d1
		jsr     sub_073206(pc)
		addq.b  #$04,d1
		jsr     sub_073206(pc)
		dbf     d7,loc_072A24
		move.w  #$0000,($00A11100).l
		jsr     sub_0731A2(pc)
		bra.w   loc_072924
loc_072A44:
		move.b  #$00,($00FFF007).l
		rts
