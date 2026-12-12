; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0023B8: 0023B8-0023D6 (confirmed: executed in the CDL runs)

sub_0023B8:
		moveq.l #$03,d5
loc_0023BA:
		move.b  $000A(a0),d7
		jsr     sub_0039E8(pc)
		cmp.b   $000A(a0),d5
		bne.s   loc_0023D4
		move.b  $0060(a0),d0
		bne.w   sub_002D20
		jmp     loc_002CD2(pc)
loc_0023D4:
		rts
