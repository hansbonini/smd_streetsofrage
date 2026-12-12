; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003266: 003266-0032D8 (confirmed: executed in the CDL runs)

sub_003266:
		cmpi.b  #$03,$007C(a0)
		bne.s   loc_0032B4
		bclr.b  #$07,$004B(a0)
		movea.w $007E(a0),a1
		move.w  $0008(a0),d0
		andi.b  #$02,d0
		move.w  $0008(a1),d1
		andi.b  #$02,d1
		eor.b   d0,d1
		bne.s   loc_0032B8
		move.w  $0010(a1),d1
		tst.b   d0
		bne.s   loc_00329C
		cmp.w   $0010(a0),d1
		bcc.s   loc_0032BE
		bra.s   loc_0032A2
loc_00329C:
		cmp.w   $0010(a0),d1
		bcs.s   loc_0032BE
loc_0032A2:
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_0032B0
		move.b  #$05,$007D(a1)
loc_0032B0:
		clr.b   $007D(a0)
loc_0032B4:
		moveq.l #$00,d7
		rts
loc_0032B8:
		moveq.l #$01,d1
		moveq.l #$60,d0
		bra.s   loc_0032C2
loc_0032BE:
		moveq.l #$02,d1
		moveq.l #$66,d0
loc_0032C2:
		move.b  d1,$007D(a0)
		move.w  a1,$004C(a0)
		jsr     sub_002C74(pc)
		move.b  #$03,$0063(a0)
		moveq.l #$FF,d7
		rts
