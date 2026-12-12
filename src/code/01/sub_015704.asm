; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015704: 015704-01572A (traced: reached by the static sweep)

sub_015704:
		jsr     sub_012A4E(pc)
		movea.w $0050(a0),a1
		bclr.b  #$01,$0009(a0)
		bclr.b  #$01,$0009(a1)
		tst.w   d7
		bpl.s   loc_015728
		bset.b  #$01,$0009(a0)
		bset.b  #$01,$0009(a1)
loc_015728:
		rts
