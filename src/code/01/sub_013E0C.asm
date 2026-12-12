; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013E0C: 013E0C-013E3E (traced: reached by the static sweep)

sub_013E0C:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_013E3A
		move.b  #$00,$005B(a0)
		move.b  #$05,$0030(a0)
		jsr     (sub_0097CE).l
		beq.s   loc_013E3A
		jsr     (sub_0104D8).l
		andi.b  #$03,d0
		beq.s   loc_013E34
		rts
loc_013E34:
		move.b  #$07,$0030(a0)
loc_013E3A:
		jmp     sub_013ED8(pc)
