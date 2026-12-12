; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0162C4: 0162C4-0163B0 (traced: reached by the static sweep)

sub_0162C4:
		move.w  $0010(a1),d1
		btst.b  #$01,$0009(a1)
		seq.b   d5
		sub.w   d0,d1
		spl.b   d4
		bpl.s   loc_0162D8
		neg.w   d1
loc_0162D8:
		eor.b   d5,d4
		sne.b   d5
		move.w  $0014(a0),d3
		sub.w   $0014(a1),d3
		bpl.s   loc_0162E8
		neg.w   d3
loc_0162E8:
		rts
loc_0162EA:
		cmpi.b  #$02,($FF18).w
		bhi.s   loc_016308
		beq.s   loc_0162FE
		move.b  ($B830).w,d0
		bsr.s   sub_0162A4
		bra.w   loc_01639A
loc_0162FE:
		move.b  ($B8B0).w,d0
		bsr.s   sub_0162A4
		bra.w   loc_016394
loc_016308:
		move.b  ($B830).w,d0
		bsr.s   sub_0162A4
		tst.b   $0079(a0)
		bne.w   loc_01639A
		move.b  ($B8B0).w,d0
		bsr.s   sub_0162A4
		tst.b   $0079(a0)
		bne.w   loc_016394
		move.w  $0010(a0),d0
		lea     ($B880).w,a1
		jsr     sub_0162C4(pc)
		move.w  d1,d2
		move.b  d5,d6
		move.b  d3,d7
		lea     ($B800).w,a1
		jsr     sub_0162C4(pc)
		cmpi.w  #$0068,d1
		bcc.s   loc_016358
		cmpi.w  #$0078,d2
		bcs.s   loc_01636C
		cmpi.w  #$0012,d3
		bcc.s   loc_01636C
		move.b  #$78,$007B(a0)
		bra.s   loc_01639A
loc_016358:
		cmpi.w  #$0078,d2
		bcc.s   loc_01636C
		cmpi.w  #$0012,d7
		bcc.s   loc_01636C
		move.b  #$78,$007B(a0)
		bra.s   loc_016394
loc_01636C:
		cmpi.b  #$01,$005D(a0)
		beq.s   loc_01639A
		bcc.s   loc_016394
		tst.b   d5
		bne.s   loc_016380
		tst.b   d6
		beq.s   loc_0163A4
		bra.s   loc_01639A
loc_016380:
		tst.b   d6
		beq.s   loc_016394
		tst.b   $0078(a0)
		beq.s   loc_016390
loc_01638A:
		movea.w $0072(a0),a1
		rts
loc_016390:
		cmp.w   d1,d2
		bcs.s   loc_01639A
loc_016394:
		lea     ($B880).w,a1
		bra.s   loc_01639E
loc_01639A:
		lea     ($B800).w,a1
loc_01639E:
		move.w  a1,$0072(a0)
		rts
loc_0163A4:
		tst.b   $0078(a0)
		bne.s   loc_01638A
		cmp.w   d1,d2
		bcc.s   loc_01639A
		bra.s   loc_016394
