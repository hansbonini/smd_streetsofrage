; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0733CA: 0733CA-07340A (confirmed: executed in the CDL runs)

sub_0733CA:
		move.b  (a4)+,d5
		bne.s   loc_0733FE
		bset.b  #$03,(a3)
		move.b  (a4)+,$0016(a3)
		move.b  (a4)+,$0017(a3)
		move.b  (a4)+,$0019(a3)
		move.b  (a4)+,$0018(a3)
		move.b  (a4)+,$001A(a3)
		move.l  $0016(a3),$001C(a3)
		move.b  $001A(a3),d0
		lsr.b   #$01,d0
		move.b  d0,$0020(a3)
		move.w  #$0000,$0022(a3)
		rts
loc_0733FE:
		subq.b  #$01,d5
		andi.w  #$00FF,d5
		lsl.w   #$02,d5
		jmp     sub_07340A(pc,d5.w)
