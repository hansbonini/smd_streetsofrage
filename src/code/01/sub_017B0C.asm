; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017B0C: 017B0C-017B2C (traced: reached by the static sweep)

sub_017B0C:
		bclr.b  #$01,$0009(a0)
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		smi.b   $0060(a0)
		bpl.s   loc_017B28
		bset.b  #$01,$0009(a0)
		neg.w   d0
loc_017B28:
		move.w  d0,$0050(a0)
