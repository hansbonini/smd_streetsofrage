; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010CCC: 010CCC-010CE6 (confirmed: executed in the CDL runs)

sub_010CCC:
		lea     ($00FF602E).l,a1
		move.w  #$06C0,d6
		move.b  (a6),d0
		andi.w  #$00F0,d0
		lsr.b   #$04,d0
		bsr.s   sub_010CE6
		move.b  (a6),d0
		andi.w  #$000F,d0
