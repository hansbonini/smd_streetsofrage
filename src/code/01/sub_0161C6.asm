; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0161C6: 0161C6-016234 (traced: reached by the static sweep)

sub_0161C6:
		move.b  #$01,$006D(a0)
		cmpi.w  #$0040,$0050(a0)
		bcc.s   loc_0161F4
		cmpi.w  #$0018,$0050(a0)
		bcs.s   loc_0161F4
		tst.b   $0061(a0)
		beq.s   loc_0161EC
		cmpi.w  #$0006,$0052(a0)
		bcs.s   loc_016222
		bra.s   loc_0161F4
loc_0161EC:
		cmpi.w  #$0018,$0052(a0)
		bcs.s   loc_016222
loc_0161F4:
		moveq.l #$08,d0
		swap    d0
		move.w  #$0018,d1
		btst.b  #$01,$0008(a1)
		beq.s   loc_016206
		neg.w   d1
loc_016206:
		add.w   $0010(a1),d1
		sub.w   $0010(a0),d1
		bpl.s   loc_016212
		neg.l   d0
loc_016212:
		move.l  d0,$001C(a0)
		jsr     sub_0179AC(pc)
		jsr     sub_016BC6(pc)
		jmp     sub_017AB8(pc)
loc_016222:
		clr.b   $0067(a0)
		clr.b   $006D(a0)
		bset.b  #$02,$0001(a0)
		jmp     sub_017B42(pc)
