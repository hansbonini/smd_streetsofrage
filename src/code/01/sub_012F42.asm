; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012F42: 012F42-012F5E (traced: reached by the static sweep)

sub_012F42:
		bclr.b  #$00,$0058(a0)
		beq.s   loc_012F5C
		ori.b   #$04,$0001(a0)
		move.w  #$000D,$0054(a0)
		move.b  #$02,$0030(a0)
loc_012F5C:
		rts
