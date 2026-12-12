; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014648: 014648-0146E2 (traced: reached by the static sweep)

sub_014648:
		jsr     sub_0154E0(pc)
		tst.w   d7
		beq.s   loc_014652
		rts
loc_014652:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_01465C
		jmp     sub_01566E(pc)
loc_01465C:
		move.b  $0040(a0),d0
		andi.b  #$0F,d0
		tst.b   d0
		bne.s   loc_0146B6
		move.l  #$00100018,d0
		jsr     sub_012A78(pc)
		btst.l  #$00,d7
		beq.s   loc_014686
		move.b  #$00,$005B(a0)
		move.b  #$01,$0030(a0)
		rts
loc_014686:
		cmpi.w  #$0070,d0
		bgt.s   loc_014692
		cmpi.w  #$0050,d0
		bgt.s   loc_0146A0
loc_014692:
		move.b  #$00,$005B(a0)
		move.b  #$07,$0030(a0)
		rts
loc_0146A0:
		jsr     (sub_0097CE).l
		beq.s   loc_014692
		move.b  #$00,$005B(a0)
		move.b  #$03,$0030(a0)
		rts
loc_0146B6:
		move.l  #$00180018,d0
		jsr     sub_012A78(pc)
		btst.l  #$00,d7
		beq.s   loc_0146D4
		move.b  #$00,$005B(a0)
		move.b  #$01,$0030(a0)
		rts
loc_0146D4:
		move.b  #$00,$005B(a0)
		move.b  #$07,$0030(a0)
		rts
