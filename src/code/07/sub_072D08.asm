; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072D08: 072D08-072D90 (confirmed: executed in the CDL runs)

sub_072D08:
		moveq.l #$00,d0
		moveq.l #$00,d1
		lea     ($00FFF00A).l,a0
		lea     ($00FFF000).l,a1
		lea     (data_072824).l,a2
		move.w  #$0002,d6
loc_072D22:
		move.b  (a0),d0
		bpl.s   loc_072D3E
		move.b  d0,d2
		subi.w  #$0081,d0
		bmi.s   loc_072D3E
		move.b  $00(a2,d0.w),d1
		cmp.b   (a1),d1
		bcs.s   loc_072D3E
		move.b  d1,(a1)
		move.b  d2,($00FFF009).l
loc_072D3E:
		move.b  #$00,(a0)+
		dbf     d6,loc_072D22
		tst.b   (a1)
		bpl.s   loc_072D4E
		move.b  #$00,(a1)
loc_072D4E:
		moveq.l #$00,d0
		btst.b  #$07,($00FFF009).l
		beq.w   loc_072F6E
		move.b  ($00FFF009).l,d0
		cmpi.b  #$a0,d0
		bcs.w   sub_072EA0
		cmpi.b  #$d0,d0
		bcs.w   sub_072DCE
		cmpi.b  #$E0,d0
		bcs.w   loc_072DA4
		cmpi.b  #$E4,d0
		bcs.w   loc_072D86
		bra.w   loc_072F6E
loc_072D86:
		subi.b  #$E0,d0
		lsl.w   #$02,d0
		jmp     sub_072D90(pc,d0.w)
