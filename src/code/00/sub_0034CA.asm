; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0034CA: 0034CA-0034E6 (confirmed: executed in the CDL runs)

sub_0034CA:
		bset.b  #$01,$0059(a0)
		jsr     sub_003504(pc)
		moveq.l #$5C,d0
		jsr     sub_002EE8(pc)
		move.l  #$FFFB0000,$0024(a0)
		jmp     sub_00357C(pc)
