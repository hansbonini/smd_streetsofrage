; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018FE8: 018FE8-019074 (confirmed: executed in the CDL runs)

sub_018FE8:
		cmpi.b  #$03,($FF18).w
		beq.s   loc_01901E
		move.l  ($B82C).w,d0
		btst.b  #$00,($FF18).w
		bne.s   loc_019008
		btst.b  #$01,($FF18).w
		beq.s   loc_019072
		move.l  ($B8AC).w,d0
loc_019008:
		move.l  d0,d1
		subi.l  #$00780000,d0
		bcs.s   loc_019058
		subi.l  #$00A80000,d1
		bcs.s   loc_019072
		move.l  d1,d0
		bra.s   loc_019058
loc_01901E:
		move.l  ($B82C).w,d0
		move.l  ($B8AC).w,d1
		cmp.l   d1,d0
		bcc.s   loc_019030
		move.l  d0,d2
		move.l  d1,d0
		move.l  d2,d1
loc_019030:
		move.l  d1,d3
		subi.l  #$00A80000,d0
		bcs.s   loc_01904A
		subi.l  #$00780000,d1
		bcs.s   loc_01904A
		cmp.l   d1,d0
		bcs.s   loc_019058
		move.l  d1,d0
		bra.s   loc_019058
loc_01904A:
		subi.l  #$00780000,d3
		bcc.s   loc_019072
		cmp.l   d3,d0
		bge.s   loc_019058
		move.l  d3,d0
loc_019058:
		move.l  #$FFFC0000,d1
		cmp.l   d1,d0
		blt.s   loc_01906C
		move.l  #$00040000,d1
		cmp.l   d1,d0
		ble.s   loc_01906E
loc_01906C:
		move.l  d1,d0
loc_01906E:
		move.l  d0,$0016(a1)
loc_019072:
		rts
