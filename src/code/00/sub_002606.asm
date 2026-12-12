; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002606: 002606-0026B0 (confirmed: executed in the CDL runs)

sub_002606:
		movea.w $004C(a0),a6
		cmpi.b  #$01,$0000(a6)
		sne.b   d6
		btst.b  #$07,$0058(a0)
		beq.s   loc_002658
		subq.b  #$01,$0062(a0)
		beq.s   loc_002652
		btst.b  #$04,$0055(a0)
		beq.s   loc_002658
		bset.b  #$03,$0037(a6)
		moveq.l #$7E,d0
		jsr     sub_002C74(pc)
		cmpi.b  #$02,$0050(a0)
		bne.s   loc_002652
		andi.w  #$0002,$0008(a0)
		addi.w  #$0080,$0008(a0)
		move.b  #$0F,$000C(a0)
		jsr     sub_003A14(pc)
loc_002652:
		bclr.b  #$07,$0058(a0)
loc_002658:
		cmpi.b  #$58,$0000(a6)
		beq.s   loc_002688
		move.b  $0030(a6),d0
		andi.b  #$FE,d0
		cmpi.b  #$76,d0
		beq.s   loc_002688
		cmpi.b  #$80,d0
		beq.s   loc_002688
		btst.b  #$05,$0055(a0)
		beq.s   loc_002688
		moveq.l #$a0,d7
		jsr     sub_0035D6(pc)
		moveq.l #$7C,d0
		jmp     sub_002C74(pc)
loc_002688:
		subq.b  #$01,$000D(a0)
		bne.s   loc_0026AE
		movea.w $004C(a0),a1
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_0026A4
		bset.b  #$01,$0037(a0)
		bra.w   sub_0025F4
loc_0026A4:
		bset.b  #$02,$0037(a1)
		bra.w   sub_0025F4
loc_0026AE:
		rts
