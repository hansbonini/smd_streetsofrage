; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013674: 013674-013690 (traced: reached by the static sweep)

sub_013674:
		jsr     sub_013F9A(pc)
		cmpi.b  #$0E,$0030(a0)
		bne.s   loc_013688
		bset.b  #$01,$0037(a0)
		rts
loc_013688:
		move.b  #$02,$005B(a0)
		rts
