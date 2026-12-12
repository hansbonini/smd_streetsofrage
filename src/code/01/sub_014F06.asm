; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014F06: 014F06-014F46 (traced: reached by the static sweep)

sub_014F06:
		bclr.b  #$02,$0037(a0)
		bne.s   loc_014F2A
		subq.w  #$0001,$0054(a0)
		beq.s   loc_014F2A
		movea.w $005C(a0),a1
		cmpi.b  #$06,$007D(a1)
		beq.s   loc_014F38
		cmpi.b  #$02,$007D(a1)
		bne.s   loc_014F2A
		rts
loc_014F2A:
		move.b  #$00,$005B(a0)
		move.b  #$03,$0030(a0)
		rts
loc_014F38:
		move.b  #$00,$005B(a0)
		move.b  #$09,$0030(a0)
		rts
