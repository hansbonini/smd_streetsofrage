; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007DC4: 007DC4-007DF0 (confirmed: executed in the CDL runs)

sub_007DC4:
		tst.b   ($FA15).w
		beq.s   loc_007DDE
		jsr     sub_00B20E(pc)
		cmpi.w  #$0160,$0018(a0)
		bcs.s   loc_007DDC
		move.w  #$0000,$0018(a0)
loc_007DDC:
		rts
loc_007DDE:
		move.b  #$01,$0030(a0)
		move.w  #$00A0,$0018(a0)
		moveq.l #$C9,d7
		jmp     sub_006ACA(pc)
