; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001794: 001794-0017A2 (confirmed: executed in the CDL runs)

sub_001794:
		jsr     (sub_010576).l
		bne.s   loc_0017A0
		addq.w  #$0002,($F904).w
loc_0017A0:
		rts
