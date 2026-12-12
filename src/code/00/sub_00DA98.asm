; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00DA98: 00DA98-00DB18 (confirmed: executed in the CDL runs)

sub_00DA98:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00DAB2
		jsr     sub_0096EC(pc)
		beq.s   loc_00DADA
		move.b  #$03,$000C(a0)
		move.w  #$0480,$0064(a0)
loc_00DAB2:
		jsr     sub_00DA6C(pc)
		beq.s   loc_00DAD4
		move.b  #$1E,$0002(a0)
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00DADA
		bne.s   loc_00DADC
		moveq.l #$00,d1
		jsr     sub_009648(pc)
		jsr     sub_009604(pc)
		beq.w   sub_009E68
loc_00DAD4:
		move.w  #$0100,$0030(a0)
loc_00DADA:
		rts
loc_00DADC:
		tst.w   $004C(a1)
		bne.s   loc_00DB0A
		move.b  $0030(a1),d0
		andi.b  #$FE,d0
		cmpi.b  #$7A,d0
		beq.s   loc_00DB0A
		cmpi.b  #$7C,d0
		beq.s   loc_00DB0A
		cmpi.b  #$7E,d0
		beq.s   loc_00DB0A
		move.b  #$03,$007D(a1)
		move.w  #$0900,$0030(a0)
		rts
loc_00DB0A:
		move.b  #$01,$007D(a1)
		move.w  #$0C00,$0030(a0)
		rts
