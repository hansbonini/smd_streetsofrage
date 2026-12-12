; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0734D2: 0734D2-073512 (confirmed: executed in the CDL runs)

sub_0734D2:
		tst.b   ($00FFF006).l
		bne.s   loc_0734E2
		lea     ($00FFF010).l,a5
		bra.s   loc_0734E8
loc_0734E2:
		lea     ($00FFF030).l,a5
loc_0734E8:
		move.b  (a4)+,(a5)
		move.b  (a4)+,$0001(a5)
		move.b  (a4)+,$0002(a5)
		move.b  (a4)+,$0003(a5)
		tst.l   (a5)
		beq.s   loc_073510
		btst.b  #$00,(a3)
		bne.s   loc_073510
		bset.b  #$02,(a3)
		move.b  #$40,d1
		move.b  #$27,d0
		jsr     sub_073286(pc)
loc_073510:
		rts
