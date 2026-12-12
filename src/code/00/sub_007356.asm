; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007356: 007356-007370 (traced: reached by the static sweep)

sub_007356:
		jsr     sub_00B20E(pc)
		cmpi.w  #$0058,$0014(a0)
		bcs.s   loc_00736E
		move.b  #$04,$0030(a0)
		andi.b  #$FB,$0001(a0)
loc_00736E:
		rts
