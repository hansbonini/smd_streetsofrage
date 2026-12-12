; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011310: 011310-01132E (confirmed: executed in the CDL runs)

sub_011310:
		tst.b   ($FA55).w
		beq.s   loc_01132C
		subq.b  #$01,($FB50).w
		bne.s   loc_01132C
		move.b  ($FB51).w,($FB50).w
		subq.b  #$01,($FA55).w
		moveq.l #$C3,d7
		jmp     sub_01069E(pc)
loc_01132C:
		rts
