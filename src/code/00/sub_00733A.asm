; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00733A: 00733A-007356 (traced: reached by the static sweep)

sub_00733A:
		subq.b  #$01,$0050(a0)
		bne.s   loc_007354
		move.b  #$08,$0030(a0)
		move.l  #$00018000,$0020(a0)
		ori.b   #$04,$0001(a0)
loc_007354:
		rts
