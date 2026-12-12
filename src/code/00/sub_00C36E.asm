; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C36E: 00C36E-00C394 (confirmed: executed in the CDL runs)

sub_00C36E:
		ori.b   #$01,$0001(a0)
		move.w  #$0077,d7
		btst.b  #$07,($00A10001).l
		bne.s   loc_00C386
		move.w  #$0081,d7
loc_00C386:
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  d7,$0000(a1)
		jmp     sub_012B02(pc)
