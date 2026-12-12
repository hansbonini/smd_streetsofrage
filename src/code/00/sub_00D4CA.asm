; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D4CA: 00D4CA-00D4EA (confirmed: executed in the CDL runs)

sub_00D4CA:
		ori.b   #$01,$0001(a0)
		move.b  #$02,$0068(a0)
		move.b  $0068(a0),$0069(a0)
		move.w  #$0040,$0054(a0)
		move.b  #$01,$0030(a0)
		rts
