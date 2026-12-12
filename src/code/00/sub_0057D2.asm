; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0057D2: 0057D2-0058E0 (traced: reached by the static sweep)

sub_0057D2:
		move.b  $0055(a0),d3
		btst.l  #$07,d3
		bne.s   loc_005846
		btst.l  #$04,d3
		beq.s   loc_005802
		tst.w   $0060(a0)
		beq.s   loc_005802
		jsr     sub_0058E0(pc)
		move.w  $0060(a0),d0
		move.w  $0062(a0),$6A(a0,d0.w)
		subq.w  #$0002,d0
		move.w  d0,$0060(a0)
		move.w  $6A(a0,d0.w),$0062(a0)
loc_005802:
		move.b  d3,d2
		andi.b  #$60,d2
		beq.s   loc_00587E
		lea     ($FF0D).w,a1
		cmpa.w  #$B800,a0
		beq.s   loc_005818
		lea     ($FF15).w,a1
loc_005818:
		jsr     sub_0058E0(pc)
		move.w  $0060(a0),d2
		move.w  $0062(a0),$6A(a0,d2.w)
		lsr.w   #$01,d2
		move.b  $0063(a0),d0
		addq.b  #$01,d0
		move.b  d0,$00(a1,d2.w)
		cmpi.w  #$001A,$0062(a0)
		beq.s   loc_005846
		addq.w  #$0002,$0060(a0)
		cmpi.w  #$0006,$0060(a0)
		bcs.s   loc_005874
loc_005846:
		cmpi.w  #$001A,($FF00).w
		bne.s   loc_005856
		move.b  #$02,$0030(a0)
		bra.s   loc_00586E
loc_005856:
		moveq.l #$00,d0
		cmpa.w  #$B800,a0
		beq.s   loc_005860
		moveq.l #$01,d0
loc_005860:
		bset.b  d0,($FF18).w
		bclr.b  #$07,$004B(a0)
		clr.b   $0030(a0)
loc_00586E:
		jmp     (loc_012784).l
loc_005874:
		move.w  $0060(a0),d2
		move.w  $6A(a0,d2.w),$0062(a0)
loc_00587E:
		andi.b  #$0C,d3
		bne.s   loc_00589E
		cmpi.w  #$0001,$0066(a0)
		bne.s   loc_0058BE
		btst.b  #$00,$0069(a0)
		beq.s   loc_0058BE
		move.b  $0054(a0),d3
		andi.b  #$0C,d3
		beq.s   loc_0058BE
loc_00589E:
		move.w  $0062(a0),d1
		andi.b  #$04,d3
		bne.s   loc_0058B4
		addq.w  #$0001,d1
		cmpi.w  #$001B,d1
		bcs.s   loc_0058BA
		moveq.l #$00,d1
		bra.s   loc_0058BA
loc_0058B4:
		subq.w  #$0001,d1
		bpl.s   loc_0058BA
		moveq.l #$1A,d1
loc_0058BA:
		move.w  d1,$0062(a0)
loc_0058BE:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_0058D0
		move.w  $0064(a0),$0066(a0)
		bchg.b  #$00,$0069(a0)
loc_0058D0:
		bsr.s   sub_0058E0
		btst.b  #$00,$0069(a0)
		bne.s   loc_0058DE
		move.w  #$06D7,(a2)
loc_0058DE:
		rts
