; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002390: 002390-0023B4 (confirmed: executed in the CDL runs)

sub_002390:
		ori.b   #$7D,d5
		clr.b   $007D(a0)
		clr.w   $004C(a0)
		moveq.l #$02,d0
		bchg.b  #$00,$0030(a0)
		move.b  $0060(a0),d1
		beq.w   sub_002EE8
		moveq.l #$30,d0
		jmp     sub_002DE6(pc)
loc_0023B2:
		rts
