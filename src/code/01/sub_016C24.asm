; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016C24: 016C24-016C2E (traced: reached by the static sweep)

sub_016C24:
		subq.b  #$01,$0078(a0)
		beq.w   loc_0171F6
		rts
