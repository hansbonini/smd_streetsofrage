; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016AEC: 016AEC-016B88 (traced: reached by the static sweep)

sub_016AEC:
		bset.b  #$02,$0001(a0)
		tst.b   ($FF18).w
		bne.s   loc_016B08
		tst.b   $0030(a0)
		beq.s   loc_016B06
		bclr.b  #$02,$0001(a0)
		addq.w  #$0004,a7
loc_016B06:
		rts
loc_016B08:
		tst.b   ($FA1A).w
		bne.s   loc_016B16
		bclr.b  #$00,$0056(a0)
		rts
loc_016B16:
		tst.b   ($FA1B).w
		beq.s   loc_016B22
		bclr.b  #$00,$0056(a0)
loc_016B22:
		move.b  $0030(a0),d1
		beq.s   loc_016B86
		bset.b  #$00,$0056(a0)
		bne.s   loc_016B86
		cmpi.b  #$0A,d1
		beq.s   loc_016B86
		tst.w   $0032(a0)
		ble.s   loc_016B86
		lea     ($B800).w,a6
		tst.b   ($FA1C).w
		beq.s   loc_016B4A
		lea     $0080(a6),a6
loc_016B4A:
		move.w  a6,$0070(a0)
		move.b  #$14,$0076(a0)
		move.b  #$0A,$0030(a0)
		bclr.b  #$02,$0001(a0)
		move.w  #$012C,$0054(a0)
		tst.b   ($FA1C).w
		beq.s   loc_016B72
		move.w  #$0186,$0054(a0)
loc_016B72:
		moveq.l #$00,d0
		move.b  d0,$0066(a0)
		move.b  d0,$0067(a0)
		move.b  d0,$0068(a0)
		move.b  d0,$006A(a0)
		addq.w  #$0004,a7
loc_016B86:
		rts
