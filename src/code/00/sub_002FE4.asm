; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002FE4: 002FE4-003010 (confirmed: executed in the CDL runs)

sub_002FE4:
		btst.b  #$05,$0055(a0)
		beq.s   loc_00300E
		moveq.l #$a0,d7
		jsr     sub_0035D6(pc)
		moveq.l #$76,d0
		moveq.l #$00,d1
		cmpi.b  #$66,$0030(a0)
		bcs.s   loc_003004
		move.w  #$0080,d0
		moveq.l #$01,d1
loc_003004:
		move.b  d1,$004A(a0)
		jsr     sub_002C74(pc)
		moveq.l #$FF,d7
loc_00300E:
		rts
