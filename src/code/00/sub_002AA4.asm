; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002AA4: 002AA4-002ADC (confirmed: executed in the CDL runs)

sub_002AA4:
		jsr     sub_00354E(pc)
		moveq.l #$02,d0
		cmpi.b  #$05,$007D(a0)
		beq.w   sub_002EE8
		bclr.b  #$00,$0044(a0)
		beq.s   loc_002ADA
		jsr     sub_0034CA(pc)
		move.l  #$00038000,d0
		btst.b  #$01,$0009(a0)
		beq.s   loc_002AD0
		neg.l   d0
loc_002AD0:
		move.l  d0,$001C(a0)
		move.b  #$01,$0045(a0)
loc_002ADA:
		rts
