; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0147C8: 0147C8-0147EE (traced: reached by the static sweep)

sub_0147C8:
		move.w  #$000A,$0054(a0)
		move.w  #$225C,d1
		moveq.l #$22,d0
		jsr     sub_01572A(pc)
		jsr     sub_015704(pc)
		move.b  #$02,$005B(a0)
		movea.w $0050(a0),a1
		ori.b   #$01,$0001(a1)
		rts
