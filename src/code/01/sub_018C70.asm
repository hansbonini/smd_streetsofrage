; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018C70: 018C70-018C92 (confirmed: executed in the CDL runs)

sub_018C70:
		jsr     sub_019570(pc)
		jsr     sub_0192A4(pc)
		jsr     sub_019282(pc)
		jsr     sub_018F5C(pc)
		jsr     sub_019074(pc)
		move.w  $0002(a1),$0050(a1)
		move.w  $0006(a1),$0052(a1)
		rts
