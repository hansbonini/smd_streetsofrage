; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00FB40: 00FB40-00FBDE (traced: reached by the static sweep)

sub_00FB40:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00FB94
		btst.b  #$03,$0031(a0)
		beq.s   loc_00FB6A
		bclr.b  #$02,$0001(a0)
		moveq.l #$04,d0
		jsr     sub_0096C0(pc)
		move.b  #$03,$000A(a0)
		move.b  #$0A,$0050(a0)
		bra.s   loc_00FB94
loc_00FB6A:
		movea.w $0070(a0),a1
		move.b  #$00,$0076(a1)
		bset.b  #$02,$0001(a0)
		move.l  #$00040000,$001C(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		beq.s   loc_00FB8E
		neg.l   $001C(a0)
loc_00FB8E:
		move.w  #$0301,$000C(a0)
loc_00FB94:
		btst.b  #$03,$0031(a0)
		beq.s   loc_00FBAA
		subq.b  #$01,$0050(a0)
		bne.s   loc_00FBDC
		move.w  #$0800,$0030(a0)
		rts
loc_00FBAA:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00FBDC
		jsr     sub_009E68(pc)
		movea.w $0042(a0),a1
		move.w  $0014(a1),$0014(a0)
		move.w  $0010(a0),d1
		sub.w   $0010(a1),d1
		bpl.s   loc_00FBCA
		neg.w   d1
loc_00FBCA:
		lea     jtbl_00FBDE(pc),a1
		moveq.l #$00,d0
		move.b  $0040(a0),d0
		add.w   d0,d0
		adda.w  $00(a1,d0.w),a1
		jmp     (a1)
loc_00FBDC:
		rts
