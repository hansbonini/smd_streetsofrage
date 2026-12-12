; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005D34: 005D34-005D7C (confirmed: executed in the CDL runs)

sub_005D34:
		jsr     sub_0097E6(pc)
		beq.s   sub_005D7C
		jsr     sub_00AA22(pc)
		bne.s   loc_005D64
		tst.b   $007C(a0)
		bne.s   loc_005D72
		jsr     sub_00AD2A(pc)
		beq.w   sub_00B20E
		move.b  #$06,$0030(a0)
		move.l  $001C(a0),d0
		neg.l   d0
		asr.l   #$02,d0
		move.l  d0,$001C(a0)
		jmp     sub_0095E8(pc)
loc_005D64:
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_005D72
		move.b  #$01,$007D(a1)
loc_005D72:
		move.b  #$07,$0030(a0)
		jmp     sub_0095E8(pc)
