; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0129F8: 0129F8-012A4E (traced: reached by the static sweep)

sub_0129F8:
		tst.w   ($FF18).w
		beq.s   loc_012A46
		cmpi.w  #$0001,($FF18).w
		beq.s   loc_012A46
		cmpi.w  #$0002,($FF18).w
		beq.s   loc_012A3E
		cmpi.b  #$01,($B880).w
		bne.s   loc_012A46
		cmpi.b  #$01,($B800).w
		bne.s   loc_012A3E
		move.l  ($B810).w,d0
		move.l  ($B890).w,d1
		sub.l   $0010(a0),d0
		sub.l   $0010(a0),d1
		tst.l   d0
		bpl.s   loc_012A34
		neg.l   d0
loc_012A34:
		tst.l   d1
		bpl.s   loc_012A3A
		neg.l   d1
loc_012A3A:
		cmp.l   d1,d0
		bmi.s   loc_012A46
loc_012A3E:
		move.w  #$B880,$005C(a0)
		rts
loc_012A46:
		move.w  #$B800,$005C(a0)
		rts
