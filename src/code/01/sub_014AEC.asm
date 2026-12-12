; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014AEC: 014AEC-014B00 (traced: reached by the static sweep)

sub_014AEC:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_014AFE
		move.b  #$00,$005B(a0)
		move.b  #$01,$0030(a0)
loc_014AFE:
		rts
