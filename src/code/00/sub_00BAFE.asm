; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BAFE: 00BAFE-00BB18 (confirmed: executed in the CDL runs)

sub_00BAFE:
		lsl.l   #$02,d0
		lsr.w   #$02,d0
		ori.w   #$4000,d0
		swap    d0
		lea     ($00C00004).l,a2
		lea     -$0004(a2),a3
		move.l  d0,(a2)
		move.w  d1,(a3)
		rts
