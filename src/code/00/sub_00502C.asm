; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00502C: 00502C-0050A6 (confirmed: executed in the CDL runs)

sub_00502C:
		tst.b   ($FA73).w
		bne.s   loc_005034
loc_005032:
		rts
loc_005034:
		clr.w   $007C(a0)
		move.w  $004C(a0),d0
		beq.s   loc_005048
		clr.w   $004C(a0)
		move.b  #$03,$0030(a0)
loc_005048:
		tst.l   $0024(a0)
		bne.s   loc_005032
		btst.b  #$05,$004B(a0)
		bne.s   loc_005090
		btst.b  #$06,$004B(a0)
		bne.s   loc_005070
		move.w  $0010(a0),d0
		cmpi.w  #$0380,d0
		bcc.w   loc_00519C
		bset.b  #$06,$004B(a0)
loc_005070:
		move.w  $0014(a0),d0
		cmpi.w  #$004C,d0
		bcs.w   loc_0051A8
		cmpi.w  #$0050,d0
		bcc.w   loc_0051A2
		bset.b  #$05,$004B(a0)
		move.b  #$80,($FA74).w
loc_005090:
		subq.b  #$01,($FA74).w
		bne.w   loc_00519C
		move.b  #$01,($FA71).w
		move.w  #$0040,($FB0C).w
		rts
