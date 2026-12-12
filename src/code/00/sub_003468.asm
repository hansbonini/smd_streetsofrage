; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003468: 003468-003496 (confirmed: executed in the CDL runs)

sub_003468:
		tst.l   $0024(a0)
		bne.s   sub_003496
		jsr     sub_00351E(pc)
		bne.w   loc_0033E4
		moveq.l #$a2,d7
		jsr     sub_0035D6(pc)
		jsr     sub_003504(pc)
		bset.b  #$01,$0059(a0)
		moveq.l #$5A,d0
		jsr     sub_002ED0(pc)
		move.b  #$0A,$0041(a0)
		jmp     sub_00357C(pc)
