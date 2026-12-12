; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015EDA: 015EDA-015F92 (traced: reached by the static sweep)

sub_015EDA:
		andi.b  #$01,$0037(a0)
		jsr     sub_016294(pc)
		jsr     sub_0179F8(pc)
		jsr     sub_017B0C(pc)
		jsr     sub_017C36(pc)
		jsr     sub_017CF2(pc)
		jsr     sub_017B52(pc)
		addq.b  #$01,$0078(a0)
		addq.b  #$01,$007B(a0)
		tst.b   $0077(a0)
		bne.w   loc_015F7A
		move.w  $0050(a0),d2
		move.w  $001C(a1),d1
		beq.s   loc_015F26
		tst.b   $0060(a0)
		beq.s   loc_015F1A
		neg.w   d1
loc_015F1A:
		tst.w   d1
		bmi.s   loc_015F2E
		cmpi.w  #$0050,d2
		bcc.s   loc_015F70
		bra.s   loc_015F34
loc_015F26:
		cmpi.w  #$0058,d2
		bcc.s   loc_015F70
		bra.s   loc_015F34
loc_015F2E:
		cmpi.w  #$0068,d2
		bcc.s   loc_015F70
loc_015F34:
		cmpi.w  #$0018,d2
		bcs.s   loc_015F70
		move.w  $0052(a0),d0
		tst.b   $0061(a0)
		beq.s   loc_015F4C
		cmpi.w  #$000A,d0
		bcc.s   loc_015F70
		bra.s   loc_015F52
loc_015F4C:
		cmpi.w  #$001C,d0
		bcc.s   loc_015F70
loc_015F52:
		tst.b   $0066(a0)
		bne.s   loc_015F70
		clr.b   $0067(a0)
		clr.b   $007B(a0)
		addq.b  #$01,$0030(a0)
		addq.w  #$0004,$0008(a0)
		jsr     sub_015898(pc)
		jmp     sub_016C2E(pc)
loc_015F70:
		tst.b   $0077(a0)
		beq.s   loc_015F7A
		clr.b   $007B(a0)
loc_015F7A:
		jsr     sub_016234(pc)
		cmpi.b  #$0A,$0078(a0)
		bcs.s   loc_015F8A
		clr.b   $0078(a0)
loc_015F8A:
		lea     jtbl_015F92(pc),a5
		jmp     loc_017A5C(pc)
