; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004F72: 004F72-004FC4 (confirmed: executed in the CDL runs)

sub_004F72:
		moveq.l #$00,d0
		move.b  $0030(a0),d0
		lsr.w   #$01,d0
		move.b  data_004FC4(pc,d0.w),d0
		move.b  d0,d1
		andi.b  #$F0,d1
		bne.s   loc_004F8C
		bclr.b  #$01,$0059(a0)
loc_004F8C:
		andi.b  #$0F,d0
		bne.s   loc_004F98
		clr.w   $004C(a0)
		rts
loc_004F98:
		move.w  $004C(a0),d1
		beq.s   loc_004FC2
		movea.w d1,a1
		cmpi.b  #$01,$0000(a1)
		beq.s   loc_004FB6
		cmpi.b  #$01,d0
		bne.s   loc_004FBC
		ori.b   #$80,$0001(a1)
		rts
loc_004FB6:
		cmpi.b  #$02,d0
		bne.s   loc_004FC2
loc_004FBC:
		ori.b   #$80,$0001(a0)
loc_004FC2:
		rts
