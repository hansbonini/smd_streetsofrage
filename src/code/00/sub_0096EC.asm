; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0096EC: 0096EC-00973E (confirmed: executed in the CDL runs)

sub_0096EC:
		tst.b   ($FF18).w
		beq.s   loc_00972E
		cmpi.b  #$03,($FF18).w
		bne.s   loc_00971E
		move.w  ($B810).w,d1
		move.w  ($B890).w,d2
		move.w  $0010(a0),d3
		sub.w   d3,d1
		bpl.s   loc_00970C
		neg.w   d1
loc_00970C:
		sub.w   d3,d2
		bpl.s   loc_009712
		neg.w   d2
loc_009712:
		cmp.w   d1,d2
		bgt.s   loc_009726
loc_009716:
		move.w  #$B880,$0042(a0)
		rts
loc_00971E:
		btst.b  #$00,($FF18).w
		beq.s   loc_009716
loc_009726:
		move.w  #$B800,$0042(a0)
		rts
loc_00972E:
		move.w  #$0400,$0030(a0)
		bset.b  #$01,$0031(a0)
		moveq.l #$00,d2
		rts
