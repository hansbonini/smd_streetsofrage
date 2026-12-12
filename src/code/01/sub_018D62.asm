; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018D62: 018D62-018DC2 (confirmed: executed in the CDL runs)

sub_018D62:
		move.l  ($E102).w,d0
		sub.l   ($E106).w,d0
		move.l  d0,$000A(a1)
		move.l  ($E10E).w,d0
		sub.l   ($E112).w,d0
		move.l  d0,$0016(a1)
		jsr     sub_019074(pc)
		jsr     sub_0194E4(pc)
		move.w  $0002(a1),$0050(a1)
		move.w  $0006(a1),$0052(a1)
		move.w  $000E(a1),$0054(a1)
		move.w  $0012(a1),$0056(a1)
		tst.b   $00A6(a1)
		beq.s   loc_018DC0
		move.l  $000E(a1),$0022(a1)
		cmpi.w  #$0008,$000E(a1)
		bcc.s   loc_018DC0
		clr.b   $00A6(a1)
		clr.l   $0022(a1)
		clr.l   $000E(a1)
		move.w  #$0003,($E000).w
loc_018DC0:
		rts
