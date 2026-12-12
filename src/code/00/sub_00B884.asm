; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B884: 00B884-00B9BA (confirmed: executed in the CDL runs)

sub_00B884:
		lea     ($F400).w,a1
		lea     ($F480).w,a2
		lsl.w   #$05,d0
		adda.w  d0,a1
		adda.w  d0,a2
		moveq.l #$0F,d7
loc_00B894:
		btst.l  #$00,d5
		bne.s   loc_00B8F4
		move.w  (a1),d0
		move.w  d0,d1
		lsr.w   #$04,d1
		move.w  d0,d2
		lsr.w   #$08,d2
		andi.w  #$000F,d0
		andi.w  #$000F,d1
		add.w   d4,d0
		bgt.s   loc_00B8B2
		moveq.l #$00,d0
loc_00B8B2:
		add.w   d4,d1
		bgt.s   loc_00B8B8
		moveq.l #$00,d1
loc_00B8B8:
		add.w   d4,d2
		bgt.s   loc_00B8BE
		moveq.l #$00,d2
loc_00B8BE:
		tst.w   d4
		bmi.s   loc_00B8EA
		move.w  (a2),d3
		andi.w  #$000F,d3
		cmp.w   d3,d0
		bcs.s   loc_00B8CE
		move.w  d3,d0
loc_00B8CE:
		move.w  (a2),d3
		lsr.w   #$04,d3
		andi.w  #$000F,d3
		cmp.w   d3,d1
		bcs.s   loc_00B8DC
		move.w  d3,d1
loc_00B8DC:
		move.w  (a2),d3
		lsr.w   #$08,d3
		andi.w  #$000F,d3
		cmp.w   d3,d2
		bcs.s   loc_00B8EA
		move.w  d3,d2
loc_00B8EA:
		lsl.w   #$04,d1
		lsl.w   #$08,d2
		add.w   d1,d0
		add.w   d2,d0
		move.w  d0,(a1)
loc_00B8F4:
		lsr.w   #$01,d5
		adda.w  #$0002,a1
		adda.w  #$0002,a2
		dbf     d7,loc_00B894
		move.b  #$01,($FA01).w
		rts
loc_00B90A:
		lea     ($F400).w,a1
		lea     ($F480).w,a2
		lsl.b   #$05,d0
		subq.w  #$0002,d0
		addi.w  #$0020,d0
		adda.w  d0,a1
		adda.w  d0,a2
		moveq.l #$10,d7
loc_00B920:
		btst.l  #$00,d5
		bne.s   loc_00B9A2
		move.w  (a1),d0
		move.w  d0,d1
		lsr.w   #$04,d1
		move.w  d0,d2
		lsr.w   #$08,d2
		andi.w  #$000F,d0
		andi.w  #$000F,d1
		add.w   d4,d0
		bpl.s   loc_00B93E
		moveq.l #$00,d0
loc_00B93E:
		add.w   d4,d1
		bpl.s   loc_00B944
		moveq.l #$00,d1
loc_00B944:
		add.w   d4,d2
		bpl.s   loc_00B94A
		moveq.l #$00,d2
loc_00B94A:
		tst.w   d4
		ble.s   loc_00B970
		cmpi.w  #$000E,d0
		blt.s   loc_00B958
		move.w  #$000E,d0
loc_00B958:
		cmpi.w  #$000E,d1
		blt.s   loc_00B962
		move.w  #$000E,d1
loc_00B962:
		cmpi.w  #$000E,d2
		blt.s   loc_00B970
		move.w  #$000E,d2
		bra.w   loc_00B998
loc_00B970:
		move.w  (a2),d3
		andi.w  #$000F,d3
		cmp.w   d3,d0
		bhi.s   loc_00B97C
		move.w  d3,d0
loc_00B97C:
		move.w  (a2),d3
		lsr.w   #$04,d3
		andi.w  #$000F,d3
		cmp.w   d3,d1
		bhi.s   loc_00B98A
		move.w  d3,d1
loc_00B98A:
		move.w  (a2),d3
		lsr.w   #$08,d3
		andi.w  #$000F,d3
		cmp.w   d3,d2
		bhi.s   loc_00B998
		move.w  d3,d2
loc_00B998:
		lsl.w   #$04,d1
		lsl.w   #$08,d2
		add.w   d1,d0
		add.w   d2,d0
		move.w  d0,(a1)
loc_00B9A2:
		lsr.w   #$01,d5
		suba.w  #$0002,a1
		suba.w  #$0002,a2
		subq.w  #$0001,d7
		bne.w   loc_00B920
		move.b  #$01,($FA01).w
		rts
