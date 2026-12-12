; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002FCC: 002FCC-002FE4 (confirmed: executed in the CDL runs)

sub_002FCC:
		btst.b  #$05,$0055(a0)
		beq.s   loc_002FE2
		moveq.l #$a0,d7
		jsr     sub_0035D6(pc)
		moveq.l #$10,d0
		jsr     sub_002EE8(pc)
		moveq.l #$FF,d7
loc_002FE2:
		rts
