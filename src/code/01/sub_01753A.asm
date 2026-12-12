; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01753A: 01753A-0175BA (traced: reached by the static sweep)

sub_01753A:
		tst.b   $0066(a0)
		beq.s   loc_017546
		movea.w $0064(a0),a1
		rts
loc_017546:
		cmpi.b  #$02,($FF18).w
		bcs.s   loc_0175B0
		beq.s   loc_0175A6
		btst.b  #$00,$004B(a0)
		beq.s   loc_01755E
		bchg.b  #$00,$0078(a0)
loc_01755E:
		cmpi.b  #$01,$005D(a0)
		bcs.s   loc_01757C
		beq.s   loc_017572
		btst.b  #$00,$0078(a0)
		beq.s   loc_0175A6
		bra.s   loc_0175B0
loc_017572:
		btst.b  #$00,$0078(a0)
		beq.s   loc_0175B0
		bra.s   loc_0175A6
loc_01757C:
		bset.b  #$00,$0074(a0)
		beq.s   loc_01758A
		movea.w $0072(a0),a1
		rts
loc_01758A:
		move.w  $0010(a0),d0
		move.w  ($B810).w,d1
		move.w  ($B890).w,d2
		sub.w   d0,d1
		bpl.s   loc_01759C
		neg.w   d1
loc_01759C:
		sub.w   d0,d2
		bpl.s   loc_0175A2
		neg.w   d2
loc_0175A2:
		cmp.w   d1,d2
		bcs.s   loc_0175B0
loc_0175A6:
		lea     ($B880).w,a1
		move.w  a1,$0072(a0)
		rts
loc_0175B0:
		lea     ($B800).w,a1
		move.w  a1,$0072(a0)
		rts
