; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C562: 00C562-00C58C (confirmed: executed in the CDL runs)

sub_00C562:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00C58A
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$79,$0000(a1)
		moveq.l #$00,d0
		jsr     sub_012B0A(pc)
		move.b  #$8E,$0000(a1)
		move.b  #$01,$0058(a1)
		jmp     sub_012B02(pc)
loc_00C58A:
		rts
