; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005DEA: 005DEA-005E1E (confirmed: executed in the CDL runs)

sub_005DEA:
		addi.l  #$00009800,$0024(a0)
		jsr     sub_00B20E(pc)
		jsr     sub_00AD2A(pc)
		beq.s   loc_005E1C
		move.w  ($FF02).w,d0
		add.w   d0,d0
		move.w  data_005E1E(pc,d0.w),d6
		cmp.w   $0018(a0),d6
		bcc.s   loc_005E1C
		move.w  d6,$0018(a0)
		move.b  #$03,$0050(a0)
		move.b  #$01,$0030(a0)
loc_005E1C:
		rts
