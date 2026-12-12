; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0151C4: 0151C4-015220 (traced: reached by the static sweep)

sub_0151C4:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_01521E
		move.b  #$03,$000A(a0)
		move.w  #$2343,$000E(a0)
		move.l  #$FFFC0000,$0024(a0)
		move.l  #$00008000,$0062(a0)
		move.l  #$00060000,$001C(a0)
		move.l  #$00002000,$005E(a0)
		move.w  $0008(a0),d0
		btst.l  #$01,d0
		bne.s   loc_015208
		neg.l   $001C(a0)
		neg.l   $005E(a0)
loc_015208:
		bclr.b  #$02,$0037(a0)
		move.b  #$00,$005B(a0)
		move.b  #$06,$0030(a0)
		subq.w  #$0005,$0032(a0)
loc_01521E:
		rts
