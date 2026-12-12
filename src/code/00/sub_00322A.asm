; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00322A: 00322A-003266 (confirmed: executed in the CDL runs)

sub_00322A:
		btst.b  #$04,$0054(a0)
		beq.s   loc_003264
		btst.b  #$05,$0055(a0)
		bne.s   loc_00324A
		btst.b  #$05,$0054(a0)
		beq.s   loc_003264
		btst.b  #$04,$0055(a0)
		beq.s   loc_003264
loc_00324A:
		moveq.l #$20,d0
		move.b  $0060(a0),d1
		beq.s   loc_003254
		moveq.l #$4A,d0
loc_003254:
		cmpi.b  #$01,$0050(a0)
		bne.s   loc_00325E
		addq.b  #$02,d0
loc_00325E:
		jsr     sub_002EE8(pc)
		moveq.l #$FF,d7
loc_003264:
		rts
