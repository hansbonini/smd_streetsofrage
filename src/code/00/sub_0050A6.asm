; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0050A6: 0050A6-0051CC (confirmed: executed in the CDL runs)

sub_0050A6:
		tst.b   ($FA56).w
		bne.s   loc_0050AE
loc_0050AC:
		rts
loc_0050AE:
		clr.w   $007C(a0)
		move.w  $004C(a0),d0
		beq.s   loc_0050C2
		clr.w   $004C(a0)
		move.b  #$03,$0030(a0)
loc_0050C2:
		tst.l   $0024(a0)
		bne.s   loc_0050AC
		btst.b  #$05,$004B(a0)
		bne.s   loc_0050FC
		move.w  $0014(a0),d0
		cmpi.w  #$0028,d0
		bcs.w   loc_0051A8
		cmpi.w  #$002C,d0
		bcc.w   loc_0051A2
		cmpi.w  #$023C,$0010(a0)
		bcc.w   loc_00519C
		bset.b  #$05,$004B(a0)
		bset.b  #$00,($FA57).w
		beq.s   loc_00516E
loc_0050FC:
		move.w  $0014(a0),d0
		cmpi.w  #$0050,d0
		bcs.w   loc_0051A8
		cmpi.w  #$0054,d0
		bcc.w   loc_0051A2
		move.w  #$00D6,d0
		cmpa.w  #$B800,a0
		beq.s   loc_00511E
		move.w  #$0164,d0
loc_00511E:
		btst.b  #$06,$004B(a0)
		bne.s   loc_00516A
		cmp.w   $0010(a0),d0
		bcs.s   loc_00519C
		subi.w  #$000C,d0
		cmp.w   $0010(a0),d0
		bcc.s   loc_005196
		addq.b  #$01,($FA76).w
		moveq.l #$00,d0
		cmpi.b  #$03,($FF18).w
		bne.s   loc_005146
		moveq.l #$01,d0
loc_005146:
		cmp.b   ($FA76).w,d0
		bcc.s   loc_00515C
		clr.b   ($FA56).w
		move.b  #$01,($DE00).w
		move.b  #$01,($FA79).w
loc_00515C:
		bset.b  #$06,$004B(a0)
		bne.s   loc_00516A
		cmpa.w  #$B800,a0
		beq.s   loc_005196
loc_00516A:
		moveq.l #$00,d0
		bra.s   loc_0051AC
loc_00516E:
		jsr     sub_007EBE(pc)
		move.b  #$46,$0000(a6)
		move.w  #$0210,$0010(a6)
		move.w  #$0010,$0014(a6)
		move.w  #$00A0,$0018(a6)
		ori.b   #$01,$0030(a0)
		move.w  #$1010,d0
		bra.s   loc_0051AC
loc_005196:
		move.w  #$0808,d0
		bra.s   loc_0051AC
loc_00519C:
		move.w  #$0404,d0
		bra.s   loc_0051AC
loc_0051A2:
		move.w  #$0101,d0
		bra.s   loc_0051AC
loc_0051A8:
		move.w  #$0202,d0
loc_0051AC:
		lea     ($FC04).w,a1
		cmpa.w  #$B800,a0
		beq.s   loc_0051BA
		lea     ($FC08).w,a1
loc_0051BA:
		andi.w  #$8080,$0054(a0)
		andi.w  #$8080,(a1)
		or.w    d0,$0054(a0)
		or.w    d0,(a1)
		rts
