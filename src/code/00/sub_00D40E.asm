; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D40E: 00D40E-00D438 (confirmed: executed in the CDL runs)

sub_00D40E:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00D420
		move.w  #$8002,d0
		moveq.l #$01,d4
		moveq.l #$00,d5
		jmp     loc_00B838(pc)
loc_00D420:
		move.b  #$04,$0068(a0)
		moveq.l #$09,d0
		jsr     sub_00B736(pc)
		jsr     sub_00B82C(pc)
		move.b  #$02,$0030(a0)
		rts
