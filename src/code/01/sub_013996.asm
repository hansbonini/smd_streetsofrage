; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013996: 013996-0139B0 (traced: reached by the static sweep)

sub_013996:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_0139AE
		move.b  #$02,$000A(a0)
		move.b  #$05,$005B(a0)
		move.w  #$0028,$0054(a0)
loc_0139AE:
		rts
