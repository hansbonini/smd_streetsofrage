; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0072F4: 0072F4-007312 (traced: reached by the static sweep)

sub_0072F4:
		cmpi.w  #$0001,($FB1A).w
		bne.s   loc_007310
		move.b  #$06,$0030(a0)
		move.l  #$FFFC0000,$0020(a0)
		ori.b   #$04,$0001(a0)
loc_007310:
		rts
