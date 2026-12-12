; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001404: 001404-00144A (confirmed: executed in the CDL runs)

sub_001404:
		move.w  ($FFCA).w,d0
		jsr     sub_0014F2(pc)
		bne.s   loc_00143A
		move.b  ($FC05).w,d1
		andi.b  #$0C,d1
		bne.s   loc_00141A
		rts
loc_00141A:
		andi.b  #$08,d1
		bne.s   loc_001428
		subq.w  #$0001,d0
		bpl.s   loc_001432
		moveq.l #$03,d0
		bra.s   loc_001432
loc_001428:
		addq.w  #$0001,d0
		cmpi.w  #$0004,d0
		bcs.s   loc_001432
		moveq.l #$00,d0
loc_001432:
		move.w  d0,($FFCA).w
		jmp     loc_0013E2(pc)
loc_00143A:
		moveq.l #$0E,d0
		jsr     (sub_00A8B8).l
		move.w  #$2000,d4
		jmp     sub_0013E6(pc)
