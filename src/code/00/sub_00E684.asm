; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E684: 00E684-00E6F2 (confirmed: executed in the CDL runs)

sub_00E684:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E6A4
		bset.b  #$02,$0001(a0)
		move.w  #$0303,$000C(a0)
		move.b  #$30,$0050(a0)
		move.w  #$0380,$0064(a0)
loc_00E6A4:
		jsr     sub_00E7B0(pc)
		bne.s   loc_00E6E8
		subq.b  #$01,$0050(a0)
		bmi.s   loc_00E6EA
		movea.w $0042(a0),a1
		move.b  $0030(a1),d0
		bclr.l  #$00,d0
		cmpi.b  #$5C,d0
		beq.s   loc_00E6EA
		cmpi.b  #$4A,d0
		beq.s   loc_00E6EA
		cmpi.b  #$78,d0
		beq.s   loc_00E6EA
		cmpi.b  #$82,d0
		beq.s   loc_00E6EA
		jsr     sub_009E4C(pc)
		moveq.l #$00,d1
		jsr     sub_009648(pc)
		jsr     sub_009604(pc)
		bne.s   loc_00E6EA
		jsr     sub_009E68(pc)
loc_00E6E8:
		rts
loc_00E6EA:
		move.w  #$0100,$0030(a0)
		rts
