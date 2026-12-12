; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01527A: 01527A-01533A (traced: reached by the static sweep)

sub_01527A:
		btst.b  #$00,$0040(a0)
		bne.s   loc_0152C0
		move.l  #$00390001,d0
		jsr     sub_012B0A(pc)
		bpl.s   loc_015296
		move.b  #$01,($FA79).w
		bra.s   loc_0152C0
loc_015296:
		moveq.l #$1F,d7
		lea     ($B880).w,a1
loc_01529C:
		adda.w  #$0080,a1
		cmpi.b  #$30,$0000(a1)
		bne.s   loc_0152B6
		cmpa.w  a0,a1
		beq.s   loc_0152B6
		cmpi.b  #$0C,$0030(a1)
		beq.s   loc_0152B6
		bra.s   loc_0152C0
loc_0152B6:
		dbf     d7,loc_01529C
		move.b  #$01,($FA79).w
loc_0152C0:
		move.b  $0040(a0),d0
		andi.b  #$0F,d0
		beq.s   loc_0152DA
		move.w  #$0050,$0054(a0)
		move.b  #$04,$005B(a0)
		jmp     loc_0154B4(pc)
loc_0152DA:
		move.w  #$225C,d1
		moveq.l #$2E,d0
		jsr     sub_01572A(pc)
		move.w  #$0014,$0054(a0)
		move.b  #$01,$005B(a0)
		movem.l a0,-(a7)
		movea.w $0050(a0),a0
		andi.b  #$FA,$0001(a0)
		move.w  #$225C,$000E(a0)
		move.w  #$0002,d0
		movea.l $0004(a0),a1
		jsr     (sub_00B1A2).l
		movem.l (a7)+,a0
		jsr     sub_01566E(pc)
		movea.w $0050(a0),a1
		bclr.b  #$01,$0009(a1)
		btst.b  #$01,$0009(a0)
		beq.s   loc_015332
		bset.b  #$01,$0009(a1)
loc_015332:
		moveq.l #$02,d0
		jmp     (sub_01569C).l
