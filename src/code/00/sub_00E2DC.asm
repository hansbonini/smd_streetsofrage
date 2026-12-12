; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E2DC: 00E2DC-00E322 (confirmed: executed in the CDL runs)

sub_00E2DC:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E308
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.b  #$01,$000A(a0)
		bclr.b  #$02,$0001(a0)
		move.b  ($FB09).w,d0
		andi.w  #$0003,d0
		lea     data_00E322(pc),a1
		move.b  $00(a1,d0.w),$0050(a0)
loc_00E308:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00E320
		jsr     sub_00E0EC(pc)
		bne.s   loc_00E320
		subq.b  #$01,$0050(a0)
		bne.s   loc_00E320
		move.w  #$0B00,$0030(a0)
loc_00E320:
		rts
