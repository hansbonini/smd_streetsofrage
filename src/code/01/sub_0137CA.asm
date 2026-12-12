; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0137CA: 0137CA-0137EE (traced: reached by the static sweep)

sub_0137CA:
		jsr     sub_01296A(pc)
		cmpi.b  #$02,$005B(a0)
		bne.s   loc_0137D8
		rts
loc_0137D8:
		move.w  #$0006,$0054(a0)
		move.b  #$03,$005B(a0)
		move.l  #$00000000,$0024(a0)
		rts
