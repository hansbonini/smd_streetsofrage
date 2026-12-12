; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072BD4: 072BD4-072BFE (confirmed: executed in the CDL runs)

sub_072BD4:
		btst.b  #$03,(a3)
		beq.s   loc_072BFC
		move.b  $0016(a3),$001C(a3)
		move.b  $0017(a3),$001D(a3)
		move.w  $0018(a3),$001E(a3)
		move.b  $001A(a3),d0
		lsr.b   #$01,d0
		move.b  d0,$0020(a3)
		move.w  #$0000,$0022(a3)
loc_072BFC:
		rts
