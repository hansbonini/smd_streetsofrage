; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01077C: 01077C-01079A (confirmed: executed in the CDL runs)

sub_01077C:
		jmp     loc_011A50(pc)
loc_010780:
		moveq.l #$15,d7
		moveq.l #$0B,d6
		lea     data_01079A(pc),a3
		jsr     sub_010B2E(pc)
		subi.b  #$0B,($FA03).w
		addi.b  #$0B,($FA02).w
		rts
