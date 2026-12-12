; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011FDA: 011FDA-012010 (traced: reached by the static sweep)

sub_011FDA:
		subq.w  #$0001,($DE06).w
		move.w  ($DE06).w,d0
		cmpi.w  #$0006,d0
		bcc.s   loc_011FFE
		move.w  #$9200,d1
		addq.w  #$0004,d0
		add.w   d1,d0
		move.w  d0,($00C00004).l
		move.w  #$0001,($DE02).w
		rts
loc_011FFE:
		addq.w  #$0001,($DE04).w
		bclr.b  #$04,($B859).w
		bclr.b  #$04,($B8D9).w
		rts
