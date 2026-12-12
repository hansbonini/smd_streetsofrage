; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BAEE: 00BAEE-00BAFE (confirmed: executed in the CDL runs)

sub_00BAEE:
		addq.b  #$01,$0058(a0)
		move.w  $0052(a0),d0
		add.w   d3,d0
		move.w  d0,$0052(a0)
		bra.s   loc_00BAC2
