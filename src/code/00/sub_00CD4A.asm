; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CD4A: 00CD4A-00CD66 (confirmed: executed in the CDL runs)

sub_00CD4A:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00CD64
		move.w  #$0004,$0054(a0)
		move.w  #$FFFF,d0
		move.l  #$00DF0000,d1
		jmp     sub_00BA40(pc)
loc_00CD64:
		rts
