; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0120EC: 0120EC-0121B0 (confirmed: executed in the CDL runs)

sub_0120EC:
		btst.b  #$04,$0059(a0)
		bne.s   loc_0120F6
		rts
loc_0120F6:
		move.b  $0054(a0),d0
		clr.w   $0054(a0)
		lea     data_0120AA(pc),a1
		move.w  ($DE04).w,d1
		btst.b  #$07,$00(a1,d1.w)
		beq.s   loc_01218C
		btst.b  #$05,$0059(a0)
		bne.s   loc_01218C
		move.b  $0059(a0),d1
		btst.l  #$00,d0
		beq.s   loc_012128
		andi.b  #$F7,$0059(a0)
		bra.s   loc_012134
loc_012128:
		btst.l  #$01,d0
		beq.s   loc_01214A
		ori.b   #$08,$0059(a0)
loc_012134:
		move.b  $0059(a0),d2
		andi.b  #$08,d2
		andi.b  #$08,d1
		eor.b   d2,d1
		beq.s   loc_01214A
		moveq.l #$B9,d7
		jsr     sub_01069E(pc)
loc_01214A:
		andi.b  #$70,d0
		beq.s   loc_012174
		moveq.l #$BA,d7
		jsr     sub_01069E(pc)
		bset.b  #$05,$0059(a0)
		addq.w  #$0001,($DE04).w
		cmpi.b  #$03,($FF18).w
		beq.s   loc_012174
		btst.b  #$03,$0059(a0)
		beq.s   loc_012174
		addq.w  #$0007,($DE04).w
loc_012174:
		lea     data_01226E(pc),a1
		btst.b  #$03,$0059(a0)
		beq.s   loc_012184
		lea     data_012276(pc),a1
loc_012184:
		cmpa.w  #$B800,a0
		beq.s   loc_012198
		bra.s   loc_01218E
loc_01218C:
		rts
loc_01218E:
		lea     ($DEA0).w,a2
		move.w  #$52C4,d0
		bra.s   loc_0121A0
loc_012198:
		lea     ($DE60).w,a2
		move.w  #$5282,d0
loc_0121A0:
		moveq.l #$01,d6
		move.w  d0,(a2)+
		move.w  #$0003,(a2)+
		move.l  #$00000002,(a2)+
		bra.s   loc_0121F2
