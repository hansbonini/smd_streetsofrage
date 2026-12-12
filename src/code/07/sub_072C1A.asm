; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072C1A: 072C1A-072C64 (confirmed: executed in the CDL runs)

sub_072C1A:
		addq.w  #$0004,a7
		btst.b  #$03,(a3)
		beq.w   loc_072CAC
		tst.b   $001C(a3)
		beq.s   loc_072C30
		subq.b  #$01,$001C(a3)
		rts
loc_072C30:
		subq.b  #$01,$001D(a3)
		beq.s   loc_072C38
		rts
loc_072C38:
		move.b  $0017(a3),$001D(a3)
		tst.b   $0020(a3)
		beq.s   loc_072C4A
		subq.b  #$01,$0020(a3)
		bra.s   loc_072C54
loc_072C4A:
		move.b  $001A(a3),$0020(a3)
		neg.w   $001E(a3)
loc_072C54:
		move.w  $001E(a3),d0
		add.w   d0,$0022(a3)
		move.w  $0010(a3),d4
		subq.w  #$0004,a7
		rts
