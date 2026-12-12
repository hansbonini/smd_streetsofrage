; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009102: 009102-009128 (confirmed: executed in the CDL runs)

sub_009102:
		move.b  #$00,($FA0E).w
		btst.b  #$07,($FC05).w
		bne.s   loc_00911A
		subq.w  #$0001,($FA10).w
		beq.s   loc_0090A4
		jmp     loc_00AE8E(pc)
loc_00911A:
		jsr     (sub_00B818).l
		move.w  #$0010,($FF00).w
		rts
