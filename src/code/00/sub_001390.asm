; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001390: 001390-0013D6 (confirmed: executed in the CDL runs)

sub_001390:
		move.w  ($FFC8).w,d0
		jsr     sub_0014F2(pc)
		bne.s   loc_0013C6
		move.b  ($FC05).w,d1
		andi.b  #$0C,d1
		bne.s   loc_0013A6
		rts
loc_0013A6:
		andi.b  #$08,d1
		bne.s   loc_0013B4
		subq.w  #$0001,d0
		bpl.s   loc_0013BE
		moveq.l #$02,d0
		bra.s   loc_0013BE
loc_0013B4:
		addq.w  #$0001,d0
		cmpi.w  #$0003,d0
		bcs.s   loc_0013BE
		moveq.l #$00,d0
loc_0013BE:
		move.w  d0,($FFC8).w
		jmp     loc_00136C(pc)
loc_0013C6:
		moveq.l #$0D,d0
		jsr     (sub_00A8B8).l
		move.w  #$2000,d4
		jmp     sub_001370(pc)
