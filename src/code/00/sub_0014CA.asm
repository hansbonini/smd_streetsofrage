; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0014CA: 0014CA-0014EA (confirmed: executed in the CDL runs)

sub_0014CA:
		jsr     sub_0014F2(pc)
		bne.s   loc_0014E0
		move.b  ($FC05).w,d1
		andi.b  #$F0,d1
		beq.s   loc_0014DE
		addq.w  #$0002,($FB0E).w
loc_0014DE:
		rts
loc_0014E0:
		moveq.l #$10,d0
		jsr     (sub_00A8B8).l
		rts
