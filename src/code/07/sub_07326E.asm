; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07326E: 07326E-073286 (confirmed: executed in the CDL runs)

sub_07326E:
		btst.b  #$00,(a3)
		bne.s   loc_073284
		jsr     sub_073298(pc)
		jsr     sub_0731FA(pc)
		move.w  #$0000,($00A11100).l
loc_073284:
		rts
