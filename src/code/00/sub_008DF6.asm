; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008DF6: 008DF6-008E1E (traced: reached by the static sweep)

sub_008DF6:
		move.b  ($FC05).w,d1
		move.b  ($F90E).w,d0
		beq.s   loc_008E04
		move.b  ($FC09).w,d1
loc_008E04:
		btst.l  #$07,d1
		beq.s   loc_008E1C
		addq.w  #$0002,($F910).w
		move.w  #$0040,($FB0C).w
		moveq.l #$E0,d7
		jmp     (sub_01069E).l
loc_008E1C:
		rts
