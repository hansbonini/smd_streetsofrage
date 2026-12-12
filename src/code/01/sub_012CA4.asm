; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012CA4: 012CA4-012CCA (traced: reached by the static sweep)

sub_012CA4:
		move.b  #$00,$0058(a0)
		movea.w $0052(a0),a1
		cmpi.b  #$38,$0000(a1)
		bne.s   loc_012CBC
		move.b  #$03,$0030(a1)
loc_012CBC:
		move.b  #$05,$005A(a0)
		move.b  #$12,$0030(a0)
		rts
