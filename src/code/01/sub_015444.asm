; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015444: 015444-0154E0 (traced: reached by the static sweep)

sub_015444:
		move.b  $0049(a0),d0
		lsr.b   #$04,d0
		cmpi.b  #$02,d0
		beq.s   loc_01548A
		move.l  #$00390001,d0
		jsr     sub_012B0A(pc)
		bmi.s   loc_015464
		move.b  #$01,$0068(a0)
		rts
loc_015464:
		move.b  $0049(a0),d0
		lsr.b   #$04,d0
		tst.b   d0
		bne.s   loc_01549E
		move.w  #$0040,($FB0C).w
		move.b  #$01,($FA79).w
		move.b  #$01,($FA71).w
		movea.w $0050(a0),a1
		jmp     (sub_0103D0).l
loc_01548A:
		move.l  #$00390001,d0
		jsr     sub_012B0A(pc)
		bmi.s   loc_01549E
		moveq.l #$00,d1
		jsr     (sub_0103D0).l
loc_01549E:
		moveq.l #$00,d1
		movea.w $0050(a0),a1
		jsr     (sub_0103D0).l
		jsr     sub_012B02(pc)
		jmp     (sub_0092F0).l
loc_0154B4:
		movea.w #$FF0C,a6
		bclr.b  #$00,$0069(a0)
		beq.s   loc_0154CA
		bclr.b  #$00,$006A(a0)
		bne.s   loc_0154D4
		bra.s   loc_0154D8
loc_0154CA:
		movea.w $005C(a0),a1
		cmpa.w  #$B800,a1
		beq.s   loc_0154D8
loc_0154D4:
		movea.w #$FF14,a6
loc_0154D8:
		moveq.l #$0A,d7
		jmp     (sub_010DA6).l
