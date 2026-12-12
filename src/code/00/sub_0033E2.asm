; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0033E2: 0033E2-003448 (confirmed: executed in the CDL runs)

sub_0033E2:
		rts
loc_0033E4:
		tst.b   $0030(a0)
		bne.s   loc_0033EC
		rts
loc_0033EC:
		jsr     (sub_0106DA).l
		jsr     sub_003504(pc)
		bset.b  #$01,$0059(a0)
		move.w  $004C(a0),d0
		beq.s   loc_003418
		movea.w d0,a1
		moveq.l #$02,d0
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_003410
		moveq.l #$01,d0
loc_003410:
		bset.b  d0,$0037(a0)
		clr.w   $004C(a0)
loc_003418:
		move.w  $007E(a0),d0
		beq.s   loc_003436
		movea.w d0,a1
		move.w  $0010(a1),d0
		move.b  #$00,$0030(a0)
		cmp.w   $0010(a0),d0
		bcc.s   loc_003436
		move.b  #$01,$0030(a0)
loc_003436:
		clr.b   $0040(a0)
		moveq.l #$56,d0
		jsr     sub_002EE8(pc)
		move.l  #$FFF70000,$0024(a0)
