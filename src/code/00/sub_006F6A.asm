; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006F6A: 006F6A-006F7C (confirmed: executed in the CDL runs)

sub_006F6A:
		subq.w  #$0001,$0062(a0)
		bne.s   loc_006F7A
		move.b  #$01,$0030(a0)
		clr.b   ($FA54).w
loc_006F7A:
		rts
