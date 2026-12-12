; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E348: 00E348-00E3A0 (confirmed: executed in the CDL runs)

sub_00E348:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E368
		bset.b  #$02,$0001(a0)
		move.w  #$0303,$000C(a0)
		move.b  #$30,$0050(a0)
		move.w  #$0380,$0064(a0)
loc_00E368:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00E388
		subq.b  #$01,$0050(a0)
		bmi.s   loc_00E38A
		jsr     sub_009E4C(pc)
		moveq.l #$40,d1
		jsr     sub_009648(pc)
		jsr     sub_009604(pc)
		bne.s   loc_00E392
		jmp     sub_009E68(pc)
loc_00E388:
		rts
loc_00E38A:
		move.w  #$0100,$0030(a0)
		rts
loc_00E392:
		jsr     sub_0092AC(pc)
		bne.s   loc_00E388
		move.w  #$0900,$0030(a0)
		rts
