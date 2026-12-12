; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009242: 009242-009250 (confirmed: executed in the CDL runs)

sub_009242:
		jsr     (sub_00B818).l
		move.w  #$000C,($FF00).w
		rts
