; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004462: 004462-004478 (confirmed: executed in the CDL runs)

sub_004462:
		tst.b   $0051(a0)
		beq.s   loc_004476
		cmpi.b  #$01,$000A(a0)
		bne.s   loc_004476
		moveq.l #$a6,d7
		jmp     sub_0035D6(pc)
loc_004476:
		rts
