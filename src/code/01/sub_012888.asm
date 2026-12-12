; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012888: 012888-0128DC (confirmed: executed in the CDL runs)

sub_012888:
		moveq.l #$00,d0
		moveq.l #$00,d1
		move.b  (a6)+,d0
		move.b  d0,d1
		cmpi.b  #$FF,d0
		beq.s   loc_0128AC
		andi.b  #$F0,d0
		beq.s   loc_0128AC
		lsr.b   #$04,d0
		add.w   d5,d0
		move.l  d7,($00C00004).l
		move.w  d0,($00C00000).l
loc_0128AC:
		move.l  d7,d2
		addi.l  #$00020000,d2
		move.l  d2,($00C00004).l
		cmpi.b  #$FF,d1
		bne.s   loc_0128CA
		move.w  d5,d1
		andi.w  #$6000,d1
		addq.b  #$05,d1
		bra.s   loc_0128D0
loc_0128CA:
		andi.b  #$0F,d1
		add.w   d5,d1
loc_0128D0:
		move.w  d1,($00C00000).l
		dbf     d6,sub_0128E2
		rts
