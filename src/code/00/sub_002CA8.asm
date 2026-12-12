; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002CA8: 002CA8-002D00 (confirmed: executed in the CDL runs)

sub_002CA8:
		movea.w $004C(a0),a1
		bclr.b  #$01,$0037(a1)
		beq.s   loc_002CC6
		clr.w   $004C(a0)
		move.b  $0060(a0),d1
		beq.s   loc_002CC8
		moveq.l #$30,d0
		jsr     sub_002DE6(pc)
		moveq.l #$FF,d7
loc_002CC6:
		rts
loc_002CC8:
		moveq.l #$02,d0
		jsr     sub_002EE8(pc)
		moveq.l #$FF,d7
		rts
loc_002CD2:
		jsr     sub_003266(pc)
		bne.s   loc_002CEA
		jsr     sub_00322A(pc)
		bne.s   loc_002CEA
		jsr     sub_002FCC(pc)
		bne.s   loc_002CEA
		jsr     sub_003028(pc)
		beq.s   loc_002CEC
loc_002CEA:
		rts
loc_002CEC:
		moveq.l #$00,d0
		move.b  $0054(a0),d0
		andi.b  #$0F,d0
		add.w   d0,d0
		move.w  jtbl_002D00(pc,d0.w),d0
		jmp     jtbl_002D00(pc,d0.w)
