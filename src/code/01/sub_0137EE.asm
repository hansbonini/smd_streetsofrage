; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0137EE: 0137EE-013808 (traced: reached by the static sweep)

sub_0137EE:
		jsr     sub_0129DE(pc)
		cmpi.b  #$0A,$0030(a0)
		bne.s   loc_013806
		move.b  #$01,$005B(a0)
		move.b  #$00,$0030(a0)
loc_013806:
		rts
