; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0159C2: 0159C2-015A5E (traced: reached by the static sweep)

sub_0159C2:
		andi.b  #$01,$0037(a0)
		clr.b   $0034(a0)
		jsr     sub_015946(pc)
		jsr     sub_0179F8(pc)
		jsr     sub_017B0C(pc)
		jsr     sub_017C36(pc)
		jsr     sub_017CF2(pc)
		jsr     sub_017B52(pc)
		btst.b  #$01,$007B(a0)
		bne.w   loc_015B2A
		cmpi.w  #$0001,d7
		bne.s   loc_0159F8
		clr.b   $007C(a1)
loc_0159F8:
		bclr.b  #$00,$004B(a0)
		beq.s   loc_015A0E
		tst.b   $005D(a0)
		bne.s   loc_015A0E
		bset.b  #$01,$007B(a0)
		rts
loc_015A0E:
		tst.b   $0077(a0)
		bne.s   loc_015A56
		cmpi.b  #$02,$0067(a0)
		beq.s   loc_015A56
		cmpi.w  #$0020,$0052(a0)
		bcc.s   loc_015A56
		cmpi.w  #$0010,$0052(a0)
		bcs.s   loc_015A56
		cmpi.w  #$0070,$0050(a0)
		bcc.s   loc_015A56
		clr.b   $0067(a0)
		addq.b  #$01,$0030(a0)
		cmpi.w  #$0004,$0008(a0)
		bcs.s   loc_015A4C
		move.b  #$09,$0078(a0)
		rts
loc_015A4C:
		clr.b   $0078(a0)
		moveq.l #$28,d0
		jmp     sub_01588A(pc)
loc_015A56:
		lea     jtbl_015A5E(pc),a5
		jmp     loc_017A5C(pc)
