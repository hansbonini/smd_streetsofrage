; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00997E: 00997E-0099A2 (confirmed: executed in the CDL runs)

sub_00997E:
		bset.b  #$04,$0048(a0)
		bne.s   loc_0099A0
		moveq.l #$d5,d7
		cmpi.b  #$26,$0000(a0)
		beq.s   loc_00999C
		moveq.l #$D8,d7
		btst.b  #$00,$0011(a0)
		beq.s   loc_00999C
		moveq.l #$D9,d7
loc_00999C:
		jmp     sub_01069E(pc)
loc_0099A0:
		rts
