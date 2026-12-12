; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015F98: 015F98-0160D0 (traced: reached by the static sweep)

sub_015F98:
		cmpi.b  #$78,$007B(a0)
		bcs.s   loc_015FBC
		clr.b   $007B(a0)
		tst.b   $0077(a0)
		bne.w   loc_01606A
		cmpi.w  #$0010,$0014(a1)
		bcs.s   loc_015FBC
		move.b  #$01,$0067(a0)
		rts
loc_015FBC:
		move.w  $0028(a0),d1
		cmpi.w  #$0080,d1
		blt.s   loc_015FCC
		cmpi.w  #$01C0,d1
		blt.s   loc_01601A
loc_015FCC:
		move.l  #$00040000,$001C(a0)
		cmpi.w  #$0120,d1
		blt.s   loc_015FDE
		neg.l   $001C(a0)
loc_015FDE:
		moveq.l #$04,d1
		swap    d1
		cmpi.b  #$02,$005D(a0)
		bne.s   loc_015FEE
		addi.w  #$8000,d1
loc_015FEE:
		cmpi.w  #$0038,$0014(a1)
		bcs.s   loc_015FF8
		neg.l   d1
loc_015FF8:
		move.l  d1,$0020(a0)
		move.b  #$28,$005C(a0)
		cmpi.b  #$02,$005D(a0)
		bne.s   loc_016010
		move.b  #$22,$005C(a0)
loc_016010:
		move.b  #$02,$0067(a0)
		jmp     sub_017AB8(pc)
loc_01601A:
		cmpi.w  #$0019,$0050(a0)
		bcs.s   loc_01606A
		moveq.l #$04,d0
		swap    d0
		cmpi.b  #$02,$005D(a0)
		bne.s   loc_016032
		addi.w  #$8000,d0
loc_016032:
		tst.b   $0060(a0)
		bmi.s   loc_016042
		btst.b  #$01,$0009(a1)
		beq.s   loc_01604C
		bra.s   loc_01606A
loc_016042:
		btst.b  #$01,$0009(a1)
		beq.s   loc_01606A
		neg.l   d0
loc_01604C:
		cmpi.w  #$0048,$0050(a0)
		bcc.s   loc_01605E
		cmpi.w  #$0020,$0052(a0)
		bcc.s   loc_01605E
		moveq.l #$00,d0
loc_01605E:
		move.l  d0,$001C(a0)
		jsr     sub_0179AC(pc)
		jmp     sub_017AB8(pc)
loc_01606A:
		moveq.l #$78,d3
		move.w  #$0090,d4
		cmpi.b  #$02,$005D(a0)
		bne.s   loc_016080
		move.w  #$0088,d3
		move.w  #$0098,d4
loc_016080:
		move.w  $0050(a0),d2
		moveq.l #$01,d0
		swap    d0
		cmp.w   d3,d2
		bls.s   loc_016092
		neg.l   d0
		cmp.w   d4,d2
		bcs.s   loc_01609E
loc_016092:
		tst.b   $0060(a0)
		bne.s   loc_01609A
		neg.l   d0
loc_01609A:
		move.l  d0,$001C(a0)
loc_01609E:
		move.l  $0020(a1),d0
		bne.s   loc_0160BA
		move.w  $001C(a1),d1
		bpl.s   loc_0160AC
		neg.w   d1
loc_0160AC:
		cmpi.w  #$0001,d1
		bcs.s   loc_0160BA
		move.l  #$FFFF0000,d0
		bra.s   loc_0160C8
loc_0160BA:
		neg.l   d0
		cmpi.b  #$02,$005D(a0)
		bne.s   loc_0160C8
		addi.w  #$8000,d0
loc_0160C8:
		move.l  d0,$0020(a0)
		jmp     sub_017AB8(pc)
