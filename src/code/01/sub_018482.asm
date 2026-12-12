; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018482: 018482-01848E (traced: reached by the static sweep)

sub_018482:
		subq.b  #$01,($FB4E).w
		bne.s   loc_01848C
		addq.w  #$0002,($FB4C).w
loc_01848C:
		rts
