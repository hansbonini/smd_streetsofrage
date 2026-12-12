; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002E96: 002E96-002ED0 (confirmed: executed in the CDL runs)

sub_002E96:
		moveq.l #$0E,d0
loc_002E98:
		bset.b  #$00,$0058(a0)
		beq.s   loc_002EB2
		bset.b  #$01,$0058(a0)
		move.b  $000A(a0),$005A(a0)
		move.b  $000D(a0),$005B(a0)
loc_002EB2:
		bra.s   sub_002EE8
loc_002EB4:
		bset.b  #$00,$0058(a0)
		beq.s   loc_002ECE
		bset.b  #$01,$0058(a0)
		move.b  $000A(a0),$005A(a0)
		move.b  $000D(a0),$005B(a0)
loc_002ECE:
		bra.s   sub_002EF2
