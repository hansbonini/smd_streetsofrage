; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0156E0: 0156E0-015704 (traced: reached by the static sweep)

sub_0156E0:
		movea.w $0050(a0),a1
		bclr.b  #$01,$0009(a0)
		bclr.b  #$01,$0009(a1)
		tst.w   $001C(a0)
		bpl.s   loc_015702
		bset.b  #$01,$0009(a0)
		bset.b  #$01,$0009(a1)
loc_015702:
		rts
