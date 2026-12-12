; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0093B4: 0093B4-0093CE (confirmed: executed in the CDL runs)

sub_0093B4:
		move.w  d6,d0
		move.w  d0,d1
		add.w   d0,d0
		add.w   d1,d0
		add.b   $0049(a0),d0
		lea     (data_027010).l,a1
		move.b  $00(a1,d0.w),$0039(a0)
		rts
