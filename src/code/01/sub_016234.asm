; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016234: 016234-016294 (traced: reached by the static sweep)

sub_016234:
		tst.b   $0079(a0)
		bne.s   loc_01623C
loc_01623A:
		rts
loc_01623C:
		cmpi.w  #$0012,$0052(a0)
		bcc.s   loc_01623A
		cmpi.w  #$0078,$0050(a0)
		bcc.s   loc_01623A
		moveq.l #$04,d0
		swap    d0
		tst.b   $0061(a0)
		beq.s   loc_016258
		neg.l   d0
loc_016258:
		move.l  d0,$0020(a0)
		move.b  #$01,$0067(a0)
		move.b  #$0A,$0068(a0)
		move.b  #$01,$006D(a0)
		bclr.b  #$02,$0001(a0)
		jsr     sub_016BC6(pc)
		move.b  #$02,$0030(a0)
		jsr     sub_016C2E(pc)
		jsr     sub_017AB8(pc)
		clr.b   $0078(a0)
		clr.b   $007B(a0)
		moveq.l #$04,d0
		jmp     loc_015884(pc)
