; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A43E: 00A43E-00A4E0 (confirmed: executed in the CDL runs)

sub_00A43E:
		tst.b   ($FA1A).w
		bne.s   loc_00A496
		btst.b  #$01,$0031(a0)
		bne.s   loc_00A47A
		bset.b  #$00,$0031(a0)
		bne.s   loc_00A466
		bset.b  #$02,$0001(a0)
		moveq.l #$0C,d0
		jsr     sub_0096C0(pc)
		move.b  #$a0,$0050(a0)
loc_00A466:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00A478
		subq.b  #$01,$0050(a0)
		bne.s   loc_00A478
		move.w  #$0100,$0030(a0)
loc_00A478:
		rts
loc_00A47A:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00A488
		bclr.b  #$02,$0001(a0)
loc_00A488:
		tst.b   ($FF18).w
		beq.s   loc_00A478
		move.w  #$0100,$0030(a0)
		rts
loc_00A496:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00A4CC
		bset.b  #$01,$0031(a0)
		bne.s   loc_00A4BE
		jsr     sub_00AD2A(pc)
		bne.s   loc_00A4CC
		bclr.b  #$02,$0001(a0)
		moveq.l #$04,d0
		jsr     sub_0096C0(pc)
		move.b  #$01,$000A(a0)
loc_00A4BE:
		jsr     sub_00973E(pc)
		bne.s   loc_00A4CC
		bclr.b  #$00,$0031(a0)
		rts
loc_00A4CC:
		moveq.l #$00,d0
		move.b  $004A(a0),d0
		add.w   d0,d0
		lea     jtbl_00A4E0(pc),a1
		move.w  $00(a1,d0.w),d0
		jmp     $00(a1,d0.w)
