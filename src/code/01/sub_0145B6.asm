; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0145B6: 0145B6-0145DE (traced: reached by the static sweep)

sub_0145B6:
		moveq.l #$1F,d7
		lea     ($B900).w,a1
loc_0145BC:
		cmpi.b  #$30,$0000(a1)
		beq.s   loc_0145D4
loc_0145C4:
		adda.w  #$0080,a1
		dbf     d7,loc_0145BC
		move.w  #$0000,$0052(a0)
		rts
loc_0145D4:
		cmpa.w  a1,a0
		beq.s   loc_0145C4
		move.w  a1,$0052(a0)
		rts
