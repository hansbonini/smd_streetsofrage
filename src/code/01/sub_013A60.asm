; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013A60: 013A60-013A7A (traced: reached by the static sweep)

sub_013A60:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_013A78
		move.w  #$0040,($FB0C).w
		move.b  #$01,($FA71).w
		move.b  #$01,($FA79).w
loc_013A78:
		rts
