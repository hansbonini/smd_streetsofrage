; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C642: 00C642-00C65A (confirmed: executed in the CDL runs)

sub_00C642:
		moveq.l #$08,d7
		move.w  #$C39A,d6
		move.l  #$00800000,d4
		jsr     sub_00B9BA(pc)
		move.b  #$02,$0030(a0)
		rts
