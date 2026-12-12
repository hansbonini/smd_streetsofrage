; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0013E6: 0013E6-001404 (confirmed: executed in the CDL runs)

sub_0013E6:
		move.w  ($FFCA).w,d0
		add.w   d0,d0
		addi.w  #$001C,d0
		add.w   d4,d0
		move.l  #$4AA40003,($00C00004).l
		move.w  d0,($00C00000).l
		rts
