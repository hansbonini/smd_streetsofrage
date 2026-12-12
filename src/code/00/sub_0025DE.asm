; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0025DE: 0025DE-0025F4 (confirmed: executed in the CDL runs)

sub_0025DE:
		clr.b   $0040(a0)
		move.b  #$02,$0041(a0)
		move.w  #$0084,d0
		jsr     sub_002EE8(pc)
		jmp     sub_003504(pc)
