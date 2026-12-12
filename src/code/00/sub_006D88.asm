; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006D88: 006D88-006D94 (confirmed: executed in the CDL runs)

sub_006D88:
		move.w  #$0003,$0024(a0)
		addq.b  #$01,$0030(a0)
		rts
