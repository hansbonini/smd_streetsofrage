; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0176E6: 0176E6-017762 (traced: reached by the static sweep)

sub_0176E6:
		subq.b  #$01,$0068(a0)
		bne.s   loc_017744
		jsr     sub_01781E(pc)
		moveq.l #$B6,d7
		jsr     (sub_01069E).l
		moveq.l #$02,d1
		swap    d1
		btst.b  #$01,$0009(a0)
		beq.s   loc_017706
		neg.l   d1
loc_017706:
		move.l  d1,$001C(a0)
		move.w  $0050(a0),d0
		lsr.w   #$01,d0
		bne.s   loc_017714
		moveq.l #$01,d0
loc_017714:
		moveq.l #$00,d1
		move.w  $0052(a0),d1
		swap    d1
		lsr.l   #$08,d1
		divs.w  d0,d1
		andi.l  #$0000FFFF,d1
		lsl.l   #$08,d1
		cmpi.l  #$00060000,d1
		bcs.s   loc_017734
		moveq.l #$06,d1
		swap    d1
loc_017734:
		tst.b   $0061(a0)
		beq.s   loc_01773C
		neg.l   d1
loc_01773C:
		move.l  d1,$0020(a0)
		moveq.l #$04,d0
		bra.s   loc_0176C4
loc_017744:
		move.w  $0028(a0),d1
		cmpi.w  #$0050,d1
		bge.s   loc_017754
		subi.w  #$0050,d1
		bra.s   loc_01775A
loc_017754:
		subi.w  #$01F0,d1
		blt.s   loc_01775E
loc_01775A:
		sub.w   d1,$0010(a0)
loc_01775E:
		jmp     sub_017AB8(pc)
