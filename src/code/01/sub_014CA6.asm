; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014CA6: 014CA6-014CCE (traced: reached by the static sweep)

sub_014CA6:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_014CCC
		move.w  #$000F,$0054(a0)
		move.w  #$2343,d1
		moveq.l #$14,d0
		jsr     sub_01572A(pc)
		move.b  #$03,$005B(a0)
		movea.w $0050(a0),a1
		ori.b   #$01,$0001(a1)
loc_014CCC:
		rts
