; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0072E2: 0072E2-0072F4 (traced: reached by the static sweep)

sub_0072E2:
		subq.b  #$01,$0050(a0)
		bne.s   loc_0072F2
		move.b  #$03,$0030(a0)
		clr.b   $0031(a0)
loc_0072F2:
		rts
