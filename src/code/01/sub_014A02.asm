; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014A02: 014A02-014A34 (traced: reached by the static sweep)

sub_014A02:
		move.w  #$FFB2,d7
		jsr     (sub_01069E).l
		move.w  #$000A,$0054(a0)
		move.w  #$0001,$005E(a0)
		move.w  #$225C,d1
		moveq.l #$22,d0
		jsr     sub_01572A(pc)
		move.b  #$03,$005B(a0)
		movea.w $0050(a0),a1
		ori.b   #$01,$0001(a1)
		rts
