; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0011C8: 0011C8-0011D4 (confirmed: executed in the CDL runs)

sub_0011C8:
		addq.w  #$0002,($FB0E).w
		moveq.l #$05,d0
		jsr     (sub_00A8B8).l
