; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015560: 015560-01559A (traced: reached by the static sweep)

sub_015560:
		movem.l d7,-(a7)
		move.w  #$FFB2,d7
		jsr     (sub_01069E).l
		movem.l (a7)+,d7
		move.b  #$04,$0030(a0)
		bclr.b  #$00,$0037(a0)
		beq.s   loc_015590
		move.b  #$00,$005B(a0)
		move.b  #$06,$0030(a0)
		jsr     sub_015604(pc)
loc_015590:
		moveq.l #$00,d0
		move.b  $0034(a1),d0
		jmp     sub_015632(pc)
