; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019484: 019484-0194E4 (confirmed: executed in the CDL runs)

sub_019484:
		move.l  #$FFF00000,$0016(a1)
		jsr     sub_019074(pc)
		jsr     sub_0194E4(pc)
		move.w  $000E(a1),$0054(a1)
		move.w  $0012(a1),$0056(a1)
		move.w  $00A2(a1),d0
		cmp.w   $000E(a1),d0
		bcs.s   loc_0194E2
		move.l  $009E(a1),$0022(a1)
		move.w  $0094(a1),$0000(a1)
		move.l  ($E09E).w,($E022).w
		move.l  ($E0A2).w,($E026).w
		move.l  ($E090).w,($E00E).w
		jsr     (sub_007EBE).l
		moveq.l #$0E,d0
		tst.b   ($FA1C).w
		beq.s   loc_0194D8
		moveq.l #$0D,d0
loc_0194D8:
		move.b  d0,$0000(a6)
		move.w  $0002(a1),$0010(a6)
loc_0194E2:
		rts
