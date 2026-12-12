; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015094: 015094-01510E (traced: reached by the static sweep)

sub_015094:
		jsr     sub_01296A(pc)
		cmpi.w  #$001E,$0054(a0)
		bne.s   loc_01510C
		jsr     (sub_0095E8).l
		subq.w  #$0004,$0032(a0)
		bgt.s   loc_0150EE
		move.w  #$FFDA,d7
		jsr     (sub_01069E).l
		move.b  #$00,$005B(a0)
		move.b  #$0C,$0030(a0)
		btst.b  #$00,$0040(a0)
		bne.s   loc_01510C
		move.l  #$00390001,d0
		jsr     sub_012B0A(pc)
		bmi.s   loc_0150E8
		moveq.l #$00,d0
		btst.b  #$00,$0041(a0)
		beq.s   loc_0150E2
		moveq.l #$01,d0
loc_0150E2:
		bset.b  d0,$0059(a1)
		rts
loc_0150E8:
		jmp     (sub_00949E).l
loc_0150EE:
		move.l  $001C(a0),d0
		asr.l   #$01,d0
		move.l  d0,$001C(a0)
		move.l  #$00000000,$0024(a0)
		move.w  #$0005,$0054(a0)
		move.b  #$04,$005B(a0)
loc_01510C:
		rts
