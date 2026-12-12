; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01132E: 01132E-011342 (confirmed: executed in the CDL runs)

sub_01132E:
		subq.w  #$0001,($FB50).w
		bne.s   loc_011340
		move.w  #$0300,($FB50).w
		moveq.l #$CC,d7
		jmp     sub_01069E(pc)
loc_011340:
		rts
