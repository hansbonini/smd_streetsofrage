; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0155BE: 0155BE-015604 (traced: reached by the static sweep)

sub_0155BE:
		movem.l d7,-(a7)
		move.w  #$FFB2,d7
		jsr     (sub_01069E).l
		movem.l (a7)+,d7
		bclr.b  #$01,$0037(a0)
		move.b  #$00,$005B(a0)
		moveq.l #$01,d0
		cmpi.b  #$0C,$0000(a1)
		beq.s   loc_0155FC
		bgt.s   loc_0155EE
		moveq.l #$00,d0
		move.b  $0034(a1),d0
loc_0155EE:
		sub.w   d0,$0032(a0)
		move.b  #$06,$0030(a0)
		jmp     sub_015604(pc)
loc_0155FC:
		move.b  #$0F,$0030(a0)
		rts
