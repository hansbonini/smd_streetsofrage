; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0139B0: 0139B0-0139E4 (traced: reached by the static sweep)

sub_0139B0:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_0139E2
		move.w  #$0002,$0058(a0)
		move.w  #$0010,d0
		move.w  #$23B6,d1
		jsr     sub_0140CE(pc)
		jsr     sub_014048(pc)
		move.w  #$001E,$0054(a0)
		move.b  #$06,$005B(a0)
		move.w  #$FFDA,d7
		jsr     (sub_01069E).l
loc_0139E2:
		rts
