; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00145A: 00145A-001476 (confirmed: executed in the CDL runs)

sub_00145A:
		move.w  ($FF02).w,d0
		addi.w  #$001C,d0
		add.w   d4,d0
		move.l  #$4BA40003,($00C00004).l
		move.w  d0,($00C00000).l
		rts
