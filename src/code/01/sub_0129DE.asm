; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0129DE: 0129DE-0129F8 (traced: reached by the static sweep)

sub_0129DE:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_0129F6
		jsr     (sub_0095E8).l
		move.b  #$00,$005B(a0)
		move.b  #$0A,$0030(a0)
loc_0129F6:
		rts
