; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073980: 073980-0739AC (confirmed: executed in the CDL runs)

sub_073980:
		move.w  $0022(a3),d5
		asr.w   #$04,d5
		add.w   d5,d4
loc_073988:
		move.w  $0026(a3),d5
		asr.w   #$04,d5
		add.w   d5,d4
		move.b  $0001(a3),d0
		move.w  d4,d5
		andi.b  #$0F,d5
		or.b    d5,d0
		move.b  d0,($00C00011).l
		lsr.w   #$04,d4
		move.b  d4,($00C00011).l
loc_0739AA:
		rts
