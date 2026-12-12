; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001104: 001104-001124 (confirmed: executed in the CDL runs)

sub_001104:
		move.b  ($FC05).w,d0
		andi.b  #$F0,d0
		bne.s   loc_001116
		jsr     sub_001546(pc)
		jmp     sub_001564(pc)
loc_001116:
		moveq.l #$BA,d7
		jsr     (sub_01069E).l
		addq.w  #$0002,($FB0E).w
		rts
