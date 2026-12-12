; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002B20: 002B20-002B38 (confirmed: executed in the CDL runs)

sub_002B20:
		jsr     sub_0039E8(pc)
		cmpi.b  #$04,$000A(a0)
		bne.s   loc_002B36
		jsr     sub_004F62(pc)
		moveq.l #$74,d0
		jmp     sub_002EE8(pc)
loc_002B36:
		rts
