; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017E3A: 017E3A-017E52 (traced: reached by the static sweep)

sub_017E3A:
		moveq.l #$00,d1
		move.b  $0000(a0),d1
		subi.b  #$55,d1
		move.b  $00(a2,d1.w),d1
		ext.w   d1
		swap    d1
		move.l  $0010(a1),d0
		rts
