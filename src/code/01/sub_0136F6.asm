; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0136F6: 0136F6-01371C (traced: reached by the static sweep)

sub_0136F6:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_01371A
		bset.b  #$01,$0037(a0)
		move.b  #$00,$005B(a0)
		move.b  #$09,$0030(a0)
		jsr     sub_013FB4(pc)
		movea.w $005C(a0),a1
		jmp     sub_013F9A(pc)
loc_01371A:
		rts
