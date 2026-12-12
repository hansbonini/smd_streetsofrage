; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07361E: 07361E-07367E (confirmed: executed in the CDL runs)

sub_07361E:
		move.b  (a4)+,d0
		tst.b   ($00FFF008).l
		bmi.s   sub_073614
		move.b  d0,$000B(a3)
		btst.b  #$00,$0000(a3)
		bne.w   loc_073726
		move.w  #$0000,$0028(a3)
		cmpi.b  #$02,$0001(a3)
		bne.w   loc_073658
		btst.b  #$02,(a3)
		bne.w   loc_073658
		moveq.l #$00,d1
		move.b  #$27,d0
		jsr     sub_073286(pc)
loc_073658:
		move.b  $000B(a3),d0
		movea.l ($00FFF014).l,a0
		tst.b   ($00FFF006).l
		beq.s   sub_07367E
		movea.l ($00FFF02C).l,a0
		tst.b   ($00FFF006).l
		bpl.s   sub_07367E
		movea.l ($00FFF018).l,a0
