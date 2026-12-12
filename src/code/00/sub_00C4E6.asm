; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C4E6: 00C4E6-00C536 (confirmed: executed in the CDL runs)

sub_00C4E6:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00C534
		moveq.l #$0B,d7
		move.w  #$044D,d6
		move.l  #$00800000,d4
		jsr     sub_00B9BA(pc)
		moveq.l #$0C,d7
		move.w  #$044D,d6
		move.l  #$00800000,d4
		jsr     sub_00B9BA(pc)
		moveq.l #$02,d0
		jsr     sub_012B0A(pc)
		move.b  #$88,$0000(a1)
		moveq.l #$0C,d0
		jsr     sub_00B736(pc)
		move.b  #$03,$0068(a0)
		jsr     sub_00B82C(pc)
		move.w  #$0032,$0054(a0)
		move.b  #$02,$0030(a0)
loc_00C534:
		rts
