; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BB40: 00BB40-00BB58 (confirmed: executed in the CDL runs)

sub_00BB40:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00BB54
		move.w  #$FFFF,d0
		move.l  #$00980080,d1
		jmp     sub_00BA40(pc)
loc_00BB54:
		jmp     sub_012B02(pc)
