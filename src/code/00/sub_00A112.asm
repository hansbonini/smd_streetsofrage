; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A112: 00A112-00A164 (confirmed: executed in the CDL runs)

sub_00A112:
		moveq.l #$04,d0
		moveq.l #$00,d2
		moveq.l #$E4,d3
		bsr.s   sub_00A0C2
loc_00A11A:
		tst.b   $0050(a0)
		beq.s   loc_00A12A
		subq.b  #$01,$0050(a0)
		bchg.b  #$00,$0011(a0)
loc_00A12A:
		jsr     sub_00A932(pc)
		bmi.s   loc_00A138
		bne.s   loc_00A13A
		bclr.b  #$04,$0031(a0)
loc_00A138:
		rts
loc_00A13A:
		bset.b  #$04,$0031(a0)
		bne.s   loc_00A138
		move.b  #$0C,$0050(a0)
		moveq.l #$00,d0
		move.b  $0034(a1),d0
		sub.w   d0,$0032(a0)
		bmi.s   loc_00A156
		rts
loc_00A156:
		bset.b  #$01,$0037(a0)
		move.w  #$0300,$0030(a0)
		rts
