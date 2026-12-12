; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D47C: 00D47C-00D4A6 (confirmed: executed in the CDL runs)

sub_00D47C:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00D48E
		move.w  #$8003,d0
		moveq.l #$01,d4
		moveq.l #$00,d5
		jmp     loc_00B838(pc)
loc_00D48E:
		move.b  #$04,$0068(a0)
		moveq.l #$0A,d0
		jsr     sub_00B736(pc)
		jsr     sub_00B82C(pc)
		move.b  #$02,$0030(a0)
		rts
