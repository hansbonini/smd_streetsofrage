; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002DAC: 002DAC-002DE6 (confirmed: executed in the CDL runs)

sub_002DAC:
		moveq.l #$3A,d0
loc_002DAE:
		bset.b  #$00,$0058(a0)
		beq.s   loc_002DC8
		bset.b  #$01,$0058(a0)
		move.b  $000A(a0),$005A(a0)
		move.b  $000D(a0),$005B(a0)
loc_002DC8:
		bra.s   sub_002DE6
loc_002DCA:
		bset.b  #$00,$0058(a0)
		beq.s   loc_002DE4
		bset.b  #$01,$0058(a0)
		move.b  $000A(a0),$005A(a0)
		move.b  $000D(a0),$005B(a0)
loc_002DE4:
		bra.s   sub_002DF0
