; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006856: 006856-006862 (confirmed: executed in the CDL runs)

sub_006856:
		subq.b  #$01,$000D(a0)
		bne.s   loc_006860
		subq.b  #$03,$0030(a0)
loc_006860:
		rts
