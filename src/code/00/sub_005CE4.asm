; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005CE4: 005CE4-005D24 (confirmed: executed in the CDL runs)

sub_005CE4:
		jsr     sub_0095E8(pc)
		addi.l  #$00008800,$0024(a0)
		jsr     sub_00AD2A(pc)
		beq.w   sub_00B20E
		tst.w   d6
		bne.s   loc_005D0C
		move.w  ($FF02).w,d0
		add.w   d0,d0
		move.w  data_005D24(pc,d0.w),d6
		cmp.w   $0018(a0),d6
		bcc.s   loc_005D22
loc_005D0C:
		move.w  d6,$0018(a0)
		move.b  #$01,$0030(a0)
		clr.w   $0008(a0)
		clr.b   $000A(a0)
		jmp     sub_00B228(pc)
loc_005D22:
		rts
