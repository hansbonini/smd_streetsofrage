; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073286: 073286-073298 (confirmed: executed in the CDL runs)

sub_073286:
		jsr     sub_073298(pc)
		jsr     sub_073206(pc)
		move.w  #$0000,($00A11100).l
		rts
