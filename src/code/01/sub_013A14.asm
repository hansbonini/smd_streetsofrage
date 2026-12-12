; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013A14: 013A14-013A60 (traced: reached by the static sweep)

sub_013A14:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_013A28
		move.w  $0058(a0),d0
		add.w   d0,$0018(a0)
		neg.w   $0058(a0)
		rts
loc_013A28:
		jsr     (sub_00AD2A).l
		move.w  d6,$0018(a0)
		move.w  #$0000,$001A(a0)
		move.w  #$003C,$0054(a0)
		move.b  #$08,$005B(a0)
		movea.w #$FF0C,a6
		movea.w $005C(a0),a1
		cmpa.w  #$B800,a1
		beq.s   loc_013A56
		movea.w #$FF14,a6
loc_013A56:
		moveq.l #$0B,d7
		jsr     (sub_010DA6).l
		rts
