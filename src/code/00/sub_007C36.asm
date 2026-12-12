; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007C36: 007C36-007C4A (traced: reached by the static sweep)

sub_007C36:
		subq.b  #$01,$0050(a0)
		bne.s   loc_007C48
		move.l  #$FFFE0000,$0024(a0)
		addq.b  #$01,$0030(a0)
loc_007C48:
		rts
