; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C442: 00C442-00C46E (confirmed: executed in the CDL runs)

sub_00C442:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00C454
		moveq.l #$00,d0
		moveq.l #$01,d4
		move.w  #$001F,d5
		jmp     loc_00B838(pc)
loc_00C454:
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$7D,$0000(a1)
		move.w  #$0064,$0054(a0)
		move.b  #$04,$0030(a0)
		rts
