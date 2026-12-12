; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018E20: 018E20-018E3C (confirmed: executed in the CDL runs)

sub_018E20:
		move.l  #$00100000,$000A(a1)
		jsr     sub_019074(pc)
		move.w  $0002(a1),$0050(a1)
		move.w  $0006(a1),$0052(a1)
		jmp     loc_018DD2(pc)
