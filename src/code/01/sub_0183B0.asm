; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0183B0: 0183B0-0183D4 (traced: reached by the static sweep)

sub_0183B0:
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_0183C4
		addq.w  #$0001,($FF02).w
		move.w  #$0028,($FF00).w
		rts
loc_0183C4:
		moveq.l #$24,d0
		tst.b   ($DE10).w
		beq.s   loc_0183CE
		moveq.l #$1C,d0
loc_0183CE:
		move.w  d0,($FF00).w
		rts
