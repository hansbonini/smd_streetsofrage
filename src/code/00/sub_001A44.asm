; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001A44: 001A44-001A8A (confirmed: executed in the CDL runs)

sub_001A44:
		moveq.l #$00,d6
		move.b  $0050(a0),d6
		lsl.w   #$02,d6
		movea.l data_001A8A(pc,d6.w),a1
		add.w   d6,d6
		move.w  data_001A9C(pc,d6.w),d1
		move.w  data_001A96(pc,d6.w),$0010(a0)
		move.w  data_001A98(pc,d6.w),$0014(a0)
		move.w  data_001A9A(pc,d6.w),$0018(a0)
		addq.b  #$01,$0030(a0)
		move.b  #$01,$0051(a0)
		cmpi.b  #$01,$0050(a0)
		bne.s   loc_001A80
		jsr     sub_000FE2(pc)
		bra.s   loc_001A86
loc_001A80:
		jsr     (sub_00B1DA).l
loc_001A86:
		jmp     sub_003A14(pc)
