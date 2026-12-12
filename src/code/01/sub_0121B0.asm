; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0121B0: 0121B0-01221E (confirmed: executed in the CDL runs)

sub_0121B0:
		move.w  #$0002,($DE02).w
		moveq.l #$03,d6
		lea     ($DE20).w,a2
		move.w  #$5286,d0
		cmpi.b  #$01,($FF18).w
		beq.s   loc_0121CC
		move.w  #$52C8,d0
loc_0121CC:
		move.w  d0,(a2)+
		move.w  #$0003,(a2)+
		move.l  #$00020002,(a2)+
		bra.s   loc_0121F2
loc_0121DA:
		moveq.l #$19,d6
		move.l  #$520E0003,($DE20).w
		move.l  #$00000001,($DE24).w
		lea     ($00FF9000).l,a2
loc_0121F2:
		move.w  #$86D7,d2
		move.w  #$84C0,d3
		btst.b  #$07,($FF44).w
		beq.s   loc_012206
		move.w  #$87C0,d3
loc_012206:
		bsr.s   sub_01221E
		bsr.s   sub_01221E
		bsr.s   sub_01221E
		btst.b  #$07,($FF44).w
		beq.s   sub_01221E
		bsr.s   sub_01221E
		bsr.s   sub_01221E
		bsr.s   sub_01221E
		bsr.s   sub_01221E
		nop
