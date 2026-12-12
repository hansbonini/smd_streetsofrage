; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017762: 017762-0177E2 (traced: reached by the static sweep)

sub_017762:
		btst.b  #$01,$0009(a0)
		beq.s   loc_017772
		tst.b   $0060(a0)
		bne.s   loc_017778
		bra.s   loc_0177CC
loc_017772:
		tst.b   $0060(a0)
		bne.s   loc_0177CC
loc_017778:
		move.l  $001C(a0),d0
		bpl.s   loc_017780
		neg.l   d0
loc_017780:
		addi.l  #$00002000,d0
		moveq.l #$06,d1
		swap    d1
		cmp.l   d1,d0
		bcs.s   loc_017790
		move.l  d1,d0
loc_017790:
		tst.w   $001C(a0)
		bpl.s   loc_017798
		neg.l   d0
loc_017798:
		move.l  d0,$001C(a0)
		cmpi.w  #$0008,$0052(a0)
		bcs.s   loc_0177C8
		move.l  $0020(a0),d0
		bpl.s   loc_0177AC
		neg.l   d0
loc_0177AC:
		addi.l  #$00002000,d0
		moveq.l #$06,d1
		swap    d1
		cmp.l   d1,d0
		bcs.s   loc_0177BC
		move.l  d1,d0
loc_0177BC:
		tst.w   $0020(a0)
		bpl.s   loc_0177C4
		neg.l   d0
loc_0177C4:
		move.l  d0,$0020(a0)
loc_0177C8:
		jmp     sub_017AB8(pc)
loc_0177CC:
		cmpi.w  #$0050,$0050(a0)
		bcs.s   loc_017778
		move.b  #$04,$0067(a0)
		move.b  #$14,$0079(a0)
		bra.s   loc_017778
