; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018F5C: 018F5C-018FE8 (confirmed: executed in the CDL runs)

sub_018F5C:
		cmpi.b  #$03,($FF18).w
		beq.s   loc_018F92
		move.l  ($B828).w,d0
		btst.b  #$00,($FF18).w
		bne.s   loc_018F7C
		btst.b  #$01,($FF18).w
		beq.s   loc_018FE6
		move.l  ($B8A8).w,d0
loc_018F7C:
		move.l  d0,d1
		subi.l  #$01100000,d0
		bcs.s   loc_018FCC
		subi.l  #$01300000,d1
		bcs.s   loc_018FE6
		move.l  d1,d0
		bra.s   loc_018FCC
loc_018F92:
		move.l  ($B828).w,d0
		move.l  ($B8A8).w,d1
		cmp.l   d1,d0
		bcc.s   loc_018FA4
		move.l  d0,d2
		move.l  d1,d0
		move.l  d2,d1
loc_018FA4:
		move.l  d1,d3
		subi.l  #$01300000,d0
		bcs.s   loc_018FBE
		subi.l  #$01100000,d1
		bcs.s   loc_018FE6
		cmp.l   d1,d0
		bcs.s   loc_018FCC
		move.l  d1,d0
		bra.s   loc_018FCC
loc_018FBE:
		subi.l  #$01100000,d3
		bcc.s   loc_018FE6
		cmp.l   d3,d0
		bge.s   loc_018FCC
		move.l  d3,d0
loc_018FCC:
		move.l  #$FFFD0000,d1
		cmp.l   d1,d0
		blt.s   loc_018FE0
		move.l  #$00030000,d1
		cmp.l   d1,d0
		ble.s   loc_018FE2
loc_018FE0:
		move.l  d1,d0
loc_018FE2:
		move.l  d0,$000A(a1)
loc_018FE6:
		rts
