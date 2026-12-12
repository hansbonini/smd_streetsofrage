; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00131A: 00131A-001360 (confirmed: executed in the CDL runs)

sub_00131A:
		move.w  ($FFC6).w,d0
		jsr     sub_0014F2(pc)
		bne.s   loc_001350
		move.b  ($FC05).w,d1
		andi.b  #$0C,d1
		bne.s   loc_001330
		rts
loc_001330:
		andi.b  #$08,d1
		bne.s   loc_00133E
		subq.w  #$0001,d0
		bpl.s   loc_001348
		moveq.l #$03,d0
		bra.s   loc_001348
loc_00133E:
		addq.w  #$0001,d0
		cmpi.w  #$0004,d0
		bcs.s   loc_001348
		moveq.l #$00,d0
loc_001348:
		move.w  d0,($FFC6).w
		jmp     loc_0012E0(pc)
loc_001350:
		moveq.l #$0C,d0
		jsr     (sub_00A8B8).l
		move.w  #$2000,d4
		jmp     sub_0012E4(pc)
