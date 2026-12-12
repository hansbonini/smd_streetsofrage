; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009800: 009800-00982C (confirmed: executed in the CDL runs)

sub_009800:
		btst.b  #$01,$0009(a0)
		bne.s   loc_00980A
		neg.w   d3
loc_00980A:
		move.w  $0010(a0),d4
		move.w  $0014(a0),d5
		movea.w $0042(a0),a1
		move.w  $0010(a1),d0
		add.w   d3,d0
		move.w  $0014(a1),d1
		bsr.s   sub_00982C
		move.l  d0,$001C(a0)
		move.l  d1,$0020(a0)
		rts
