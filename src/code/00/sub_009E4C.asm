; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009E4C: 009E4C-009E68 (confirmed: executed in the CDL runs)

sub_009E4C:
		bclr.b  #$01,$0009(a0)
		movea.w $0042(a0),a1
		move.w  $0010(a1),d1
		cmp.w   $0010(a0),d1
		bgt.s   loc_009E66
		bset.b  #$01,$0009(a0)
loc_009E66:
		rts
