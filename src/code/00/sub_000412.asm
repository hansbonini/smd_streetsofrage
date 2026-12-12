; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000412: 000412-000436 (confirmed: executed in the CDL runs)

sub_000412:
		jsr     (sub_007F50).l
		lea     ($00C00000).l,a1
		move.l  #$000E000E,d1
		move.l  #$C0000000,($00C00004).l
		jsr     (sub_0103F0).l
loc_000434:
		bra.s   loc_000434
