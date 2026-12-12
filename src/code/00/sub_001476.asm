; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001476: 001476-0014BC (confirmed: executed in the CDL runs)

sub_001476:
		move.w  ($FF02).w,d0
		jsr     sub_0014F2(pc)
		bne.s   loc_0014AC
		move.b  ($FC05).w,d1
		andi.b  #$0C,d1
		bne.s   loc_00148C
		rts
loc_00148C:
		andi.b  #$08,d1
		bne.s   loc_00149A
		subq.w  #$0001,d0
		bpl.s   loc_0014A4
		moveq.l #$07,d0
		bra.s   loc_0014A4
loc_00149A:
		addq.w  #$0001,d0
		cmpi.w  #$0008,d0
		bcs.s   loc_0014A4
		moveq.l #$00,d0
loc_0014A4:
		move.w  d0,($FF02).w
		jmp     loc_001456(pc)
loc_0014AC:
		moveq.l #$0F,d0
		jsr     (sub_00A8B8).l
		move.w  #$2000,d4
		jmp     sub_00145A(pc)
