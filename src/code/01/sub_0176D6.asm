; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0176D6: 0176D6-0176E6 (traced: reached by the static sweep)

sub_0176D6:
		subq.b  #$01,$0068(a0)
		bne.s   loc_017744
		moveq.l #$2C,d0
		move.b  #$0A,$0068(a0)
		bra.s   loc_0176C4
