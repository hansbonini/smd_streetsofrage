; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015946: 015946-0159C2 (traced: reached by the static sweep)

sub_015946:
		clr.b   $0079(a0)
		tst.b   $0066(a0)
		beq.s   loc_015956
		movea.w $0064(a0),a1
		rts
loc_015956:
		cmpi.b  #$02,($FF18).w
		bcs.s   loc_0159AC
		beq.s   loc_0159A6
		lea     ($B800).w,a1
		jsr     sub_0179F8(pc)
		move.b  $0077(a0),d1
		lea     ($B880).w,a1
		jsr     sub_0179F8(pc)
		move.b  $0077(a0),d2
		beq.s   loc_015980
		tst.b   d1
		beq.s   loc_015986
		bra.s   loc_0159AC
loc_015980:
		tst.b   d1
		bne.s   loc_015986
		bra.s   loc_0159A6
loc_015986:
		tst.b   $0074(a0)
		bne.s   loc_0159BC
		move.w  $0010(a0),d1
		move.b  d1,d2
		sub.w   ($B810).w,d1
		bpl.s   loc_01599A
		neg.w   d1
loc_01599A:
		sub.w   ($B890).w,d2
		bpl.s   loc_0159A2
		neg.w   d2
loc_0159A2:
		cmp.w   d1,d2
		bcc.s   loc_0159AC
loc_0159A6:
		lea     ($B880).w,a1
		bra.s   loc_0159B0
loc_0159AC:
		lea     ($B800).w,a1
loc_0159B0:
		move.w  a1,$0072(a0)
		move.b  #$01,$0074(a0)
		rts
loc_0159BC:
		movea.w $0072(a0),a1
		rts
