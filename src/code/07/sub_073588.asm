; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073588: 073588-0735B4 (confirmed: executed in the CDL runs)

sub_073588:
		move.b  (a4)+,d1
		ori.b   #$08,d1
		move.b  #$22,d0
		jsr     sub_073286(pc)
		move.b  (a4)+,d1
		move.b  (a4)+,d0
		lsl.b   #$04,d0
		or.b    d0,d1
		move.b  $0014(a3),d0
		andi.b  #$C0,d0
		or.b    d0,d1
		move.b  d1,$0014(a3)
		move.b  #$B4,d0
		bra.w   sub_07326E
