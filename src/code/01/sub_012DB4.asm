; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012DB4: 012DB4-012DDA (traced: reached by the static sweep)

sub_012DB4:
		subq.w  #$0001,$0056(a0)
		bne.s   loc_012DD8
		movea.w $0050(a0),a1
		move.b  #$04,$0030(a1)
		movea.w $0052(a0),a1
		move.b  #$01,$0058(a1)
		move.w  #$000A,$0054(a0)
		addq.b  #$01,$0030(a0)
loc_012DD8:
		rts
