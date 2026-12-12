; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018DC2: 018DC2-018E20 (confirmed: executed in the CDL runs)

sub_018DC2:
		move.l  #$00100000,$000A(a1)
		jsr     sub_019074(pc)
		jsr     sub_0190E0(pc)
loc_018DD2:
		tst.b   ($FA1D).w
		beq.s   loc_018DDC
		jsr     sub_018E3C(pc)
loc_018DDC:
		move.w  $008C(a1),d0
		cmp.w   $0002(a1),d0
		bhi.s   loc_018E1E
		move.l  $0096(a1),$001A(a1)
		move.l  $009A(a1),$001E(a1)
		move.l  $009E(a1),$0022(a1)
		move.l  $00A2(a1),$0026(a1)
		move.w  $0094(a1),$0000(a1)
		jsr     (sub_007EBE).l
		moveq.l #$0E,d0
		tst.b   ($FA1C).w
		beq.s   loc_018E14
		moveq.l #$0D,d0
loc_018E14:
		move.b  d0,$0000(a6)
		move.w  $0002(a1),$0010(a6)
loc_018E1E:
		rts
