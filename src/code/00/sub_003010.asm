; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003010: 003010-003028 (confirmed: executed in the CDL runs)

sub_003010:
		btst.b  #$05,$0055(a0)
		beq.s   loc_003026
		moveq.l #$a0,d7
		jsr     sub_0035D6(pc)
		moveq.l #$3C,d0
		jsr     sub_002DE6(pc)
		moveq.l #$FF,d7
loc_003026:
		rts
