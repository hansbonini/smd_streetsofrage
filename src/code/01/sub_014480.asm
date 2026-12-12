; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014480: 014480-0144D2 (traced: reached by the static sweep)

sub_014480:
		tst.w   $0032(a0)
		ble.s   loc_014458
		cmpi.b  #$06,$0030(a0)
		beq.s   loc_014458
		cmpi.b  #$0B,$0030(a0)
		beq.s   loc_014458
		lea     ($B880).w,a1
		moveq.l #$1F,d7
loc_01449C:
		adda.w  #$0080,a1
		cmpi.b  #$30,$0000(a1)
		bne.s   loc_0144BA
		cmpa.w  a0,a1
		beq.s   loc_0144BA
		cmpi.b  #$06,$0030(a1)
		beq.s   loc_0144BE
		bset.b  #$00,($FA53).w
loc_0144BA:
		dbf     d7,loc_01449C
loc_0144BE:
		move.b  #$00,$005B(a0)
		move.b  #$06,$0030(a0)
		jsr     sub_015604(pc)
		bra.w   loc_014430
