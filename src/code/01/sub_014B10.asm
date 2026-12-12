; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014B10: 014B10-014B62 (traced: reached by the static sweep)

sub_014B10:
		tst.w   $0032(a0)
		bgt.s   loc_014B20
		move.w  #$FFDA,d7
		jsr     (sub_01069E).l
loc_014B20:
		andi.b  #$FB,$0001(a0)
		move.w  #$2343,d1
		moveq.l #$24,d0
		jsr     sub_01572A(pc)
		move.l  #$00012000,$0062(a0)
		move.l  #$00000000,$0020(a0)
		move.b  #$01,$005B(a0)
		movea.w $005C(a0),a1
		movea.w $0050(a0),a1
		ori.b   #$01,$0001(a1)
		andi.b  #$FB,$0001(a1)
		move.b  #$00,$000A(a1)
		rts
