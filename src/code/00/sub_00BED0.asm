; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BED0: 00BED0-00BEEC (traced: reached by the static sweep)

sub_00BED0:
		ori.b   #$01,$0001(a0)
		move.l  #$00FF0620,$0050(a0)
		move.w  #$0004,$0054(a0)
		move.b  #$01,$0030(a0)
		rts
