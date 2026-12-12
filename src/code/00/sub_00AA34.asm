; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AA34: 00AA34-00AAA0 (confirmed: executed in the CDL runs)

sub_00AA34:
		lea     ($FB22).w,a4
		move.w  (a4)+,d3
		beq.s   loc_00AA58
		moveq.l #$04,d4
loc_00AA3E:
		move.w  (a4)+,d0
		beq.s   loc_00AA54
		movea.w d0,a1
		cmpa.w  a1,a0
		beq.s   loc_00AA50
		jsr     sub_00ABA4(pc)
		bne.w   loc_00AA98
loc_00AA50:
		subq.b  #$01,d3
		beq.s   loc_00AA58
loc_00AA54:
		dbf     d4,loc_00AA3E
loc_00AA58:
		btst.b  #$00,($FF18).w
		beq.s   loc_00AA78
		lea     ($B800).w,a1
		btst.b  #$01,$0059(a1)
		bne.s   loc_00AA78
		btst.b  #$00,$007C(a1)
		bne.s   loc_00AA9C
		bsr.s   sub_00AAA0
		bne.s   loc_00AA98
loc_00AA78:
		btst.b  #$01,($FF18).w
		beq.s   loc_00AA9C
		lea     ($B880).w,a1
		btst.b  #$01,$0059(a1)
		bne.s   loc_00AA9C
		btst.b  #$00,$007C(a1)
		bne.s   loc_00AA9C
		bsr.s   sub_00AAA0
		beq.s   loc_00AA9A
loc_00AA98:
		move.b  d7,d7
loc_00AA9A:
		rts
loc_00AA9C:
		moveq.l #$00,d7
		rts
