; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0022E0: 0022E0-002332 (confirmed: executed in the CDL runs)

sub_0022E0:
		jsr     sub_0022A4(pc)
		bne.s   loc_00231C
		clr.l   $0024(a0)
		jsr     sub_002CA8(pc)
		bne.s   loc_00231C
		bclr.b  #$03,$0037(a0)
		bne.s   loc_00231E
		movea.w $004C(a0),a1
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_002312
		move.b  $0030(a1),d0
		andi.b  #$FE,d0
		cmpi.b  #$7C,d0
		beq.s   loc_00231C
loc_002312:
		jsr     sub_002FE4(pc)
		bne.s   loc_00231C
		bsr.s   sub_002332
		beq.s   loc_00235A
loc_00231C:
		rts
loc_00231E:
		move.b  #$05,$004E(a0)
		addi.w  #$0010,$0018(a0)
		move.w  #$0082,d0
		jmp     sub_002EE8(pc)
