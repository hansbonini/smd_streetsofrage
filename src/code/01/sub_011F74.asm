; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011F74: 011F74-011FA8 (traced: reached by the static sweep)

sub_011F74:
		move.b  ($B859).w,d0
		andi.b  #$08,d0
		move.b  ($B8D9).w,d1
		andi.b  #$08,d1
		eor.b   d0,d1
		beq.s   loc_011F94
		addq.w  #$0001,($DE04).w
		move.b  #$11,($FA78).w
		rts
loc_011F94:
		tst.b   d0
		bne.s   loc_011FA0
		move.w  #$000B,($DE04).w
		rts
loc_011FA0:
		move.w  #$0012,($DE04).w
		rts
