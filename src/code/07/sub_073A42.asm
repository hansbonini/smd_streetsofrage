; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073A42: 073A42-073A64 (confirmed: executed in the CDL runs)

sub_073A42:
		bset.b  #$04,(a3)
		move.b  #$1F,d4
		add.b   $0001(a3),d4
		move.b  d4,($00C00011).l
		btst.b  #$02,(a3)
		beq.s   loc_073A62
		move.b  #$FF,($00C00011).l
loc_073A62:
		rts
