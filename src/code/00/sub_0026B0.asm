; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0026B0: 0026B0-0026E2 (confirmed: executed in the CDL runs)

sub_0026B0:
		cmpi.b  #$05,$007D(a0)
		beq.s   loc_0026D8
		jsr     sub_0039E8(pc)
		cmpi.b  #$03,$000A(a0)
		bne.s   loc_0026D6
		bset.b  #$07,$0058(a0)
		move.b  #$08,$0062(a0)
		moveq.l #$7A,d0
		jmp     sub_002C74(pc)
loc_0026D6:
		rts
loc_0026D8:
		clr.w   $004C(a0)
		moveq.l #$02,d0
		jmp     sub_002EE8(pc)
