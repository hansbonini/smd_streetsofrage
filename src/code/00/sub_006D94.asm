; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006D94: 006D94-006DB2 (confirmed: executed in the CDL runs)

sub_006D94:
		addi.l  #$00005800,$0024(a0)
		jsr     sub_00B20E(pc)
		moveq.l #$18,d3
		jsr     sub_00AD24(pc)
		beq.s   loc_006DB0
		move.b  #$01,$0047(a0)
		bra.s   sub_006D72
loc_006DB0:
		rts
