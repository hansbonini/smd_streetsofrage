; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01533A: 01533A-015362 (traced: reached by the static sweep)

sub_01533A:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_015360
		move.b  #$02,$005B(a0)
		move.w  #$0014,$0054(a0)
		move.w  #$225C,d1
		moveq.l #$22,d0
		jsr     sub_01572A(pc)
		movea.w $0050(a0),a1
		ori.b   #$01,$0001(a1)
loc_015360:
		rts
