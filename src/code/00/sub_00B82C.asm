; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B82C: 00B82C-00B884 (confirmed: executed in the CDL runs)

sub_00B82C:
		jsr     sub_010538(pc)
		move.b  $0068(a0),$0069(a0)
		rts
loc_00B838:
		tst.b   $0069(a0)
		beq.s   loc_00B84A
		subq.b  #$01,$0069(a0)
		bne.s   loc_00B858
		move.b  $0068(a0),$0069(a0)
loc_00B84A:
		bclr.l  #$0F,d0
		bne.s   loc_00B854
		bra.w   sub_00B884
loc_00B854:
		bra.w   loc_00B90A
loc_00B858:
		rts
loc_00B85A:
		tst.b   $0069(a0)
		beq.s   loc_00B86C
		subq.b  #$01,$0069(a0)
		bne.s   loc_00B882
		move.b  $0068(a0),$0069(a0)
loc_00B86C:
		moveq.l #$03,d0
		moveq.l #$FE,d4
loc_00B870:
		movem.l d0/d4,-(a7)
		moveq.l #$00,d5
		jsr     sub_00B884(pc)
		movem.l (a7)+,d0/d4
		dbf     d0,loc_00B870
loc_00B882:
		rts
