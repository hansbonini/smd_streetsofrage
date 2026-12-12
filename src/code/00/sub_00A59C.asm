; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A59C: 00A59C-00A5F4 (confirmed: executed in the CDL runs)

sub_00A59C:
		bset.b  #$00,$0001(a0)
		jsr     sub_00A56C(pc)
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_00A5DC
		btst.b  #$07,$0040(a0)
		bne.s   loc_00A5BE
loc_00A5B6:
		jsr     sub_0097E6(pc)
		beq.s   loc_00A5D8
		bra.s   loc_00A5C8
loc_00A5BE:
		move.w  ($E002).w,d0
		cmp.w   $0010(a0),d0
		bcs.s   loc_00A5D8
loc_00A5C8:
		bclr.b  #$00,$0001(a0)
		bclr.b  #$07,$0040(a0)
		moveq.l #$01,d0
		rts
loc_00A5D8:
		moveq.l #$00,d0
		rts
loc_00A5DC:
		btst.b  #$07,$0040(a0)
		bne.s   loc_00A5B6
		move.w  ($E002).w,d0
		addi.w  #$0144,d0
		cmp.w   $0010(a0),d0
		blt.s   loc_00A5C8
		bra.s   loc_00A5D8
