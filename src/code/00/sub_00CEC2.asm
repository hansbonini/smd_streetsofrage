; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CEC2: 00CEC2-00CEEC (confirmed: executed in the CDL runs)

sub_00CEC2:
		tst.b   $0058(a0)
		beq.s   loc_00CEEA
		move.w  #$FFA1,d7
		jsr     sub_01069E(pc)
		move.b  #$00,$0058(a0)
		move.w  #$000A,$0054(a0)
		move.b  #$06,$0030(a0)
		movea.w #$F41A,a1
		jmp     sub_00CFA4(pc)
loc_00CEEA:
		rts
