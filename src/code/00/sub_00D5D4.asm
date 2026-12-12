; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D5D4: 00D5D4-00D5F4 (confirmed: executed in the CDL runs)

sub_00D5D4:
		ori.b   #$01,$0001(a0)
		move.b  #$01,$0068(a0)
		move.b  $0068(a0),$0069(a0)
		move.w  #$0010,$0054(a0)
		move.b  #$01,$0030(a0)
		rts
