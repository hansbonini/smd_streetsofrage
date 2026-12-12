; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018C92: 018C92-018CC4 (confirmed: executed in the CDL runs)

sub_018C92:
		jsr     sub_018ECA(pc)
		jsr     sub_018F32(pc)
		jsr     sub_018F5C(pc)
		jsr     sub_018FE8(pc)
		jsr     sub_019074(pc)
		jsr     sub_0190AA(pc)
		move.w  $0002(a1),$0050(a1)
		move.w  $0006(a1),$0052(a1)
		move.w  $000E(a1),$0054(a1)
		move.w  $0012(a1),$0056(a1)
		rts
