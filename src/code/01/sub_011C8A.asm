; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011C8A: 011C8A-011CCA (traced: reached by the static sweep)

sub_011C8A:
		addq.w  #$0001,($DE06).w
		move.w  ($DE06).w,d0
		cmpi.w  #$0006,d0
		bcc.s   loc_011CB8
		move.w  #$9200,d1
		addq.w  #$0004,d0
		btst.b  #$07,($FF44).w
		beq.s   loc_011CA8
		addq.w  #$0004,d0
loc_011CA8:
		add.w   d1,d0
		move.w  d0,($00C00004).l
		move.w  #$0001,($DE02).w
		rts
loc_011CB8:
		tst.b   ($FF36).w
		beq.s   loc_011CC4
		move.w  #$0012,($DE04).w
loc_011CC4:
		addq.w  #$0001,($DE04).w
		rts
