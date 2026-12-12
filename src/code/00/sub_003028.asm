; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003028: 003028-003084 (confirmed: executed in the CDL runs)

sub_003028:
		bclr.b  #$05,$0058(a0)
		bne.s   loc_00303A
		btst.b  #$04,$0055(a0)
		bne.s   loc_00304C
		rts
loc_00303A:
		bset.b  #$01,$0058(a0)
		move.b  #$01,$005A(a0)
		move.b  #$02,$005B(a0)
loc_00304C:
		jsr     sub_003136(pc)
		bne.s   loc_003080
		bclr.b  #$00,$0059(a0)
		beq.s   loc_003070
		bclr.b  #$01,$0058(a0)
		move.b  $005D(a0),d0
		andi.w  #$00FE,d0
		addq.w  #$0002,d0
		cmpi.b  #$20,d0
		bcs.s   loc_003078
loc_003070:
		move.b  #$10,$005C(a0)
		moveq.l #$18,d0
loc_003078:
		move.b  d0,$005D(a0)
		jsr     sub_002EE8(pc)
loc_003080:
		moveq.l #$FF,d7
		rts
