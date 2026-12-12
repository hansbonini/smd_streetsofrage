; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00529A: 00529A-0052AE (confirmed: executed in the CDL runs)

sub_00529A:
		move.b  #$01,($FA4B).w
		move.w  #$0040,($FB0C).w
		move.b  #$01,($FA71).w
		rts
