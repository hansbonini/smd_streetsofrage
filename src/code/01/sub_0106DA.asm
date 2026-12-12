; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0106DA: 0106DA-0106E6 (confirmed: executed in the CDL runs)

sub_0106DA:
		moveq.l #$00,d0
		move.b  $0050(a0),d0
		move.b  data_0106E6(pc,d0.w),d7
		bra.s   sub_01069E
