; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F078: 00F078-00F0E6 (confirmed: executed in the CDL runs)

sub_00F078:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F0AE
		movea.w $003E(a0),a1
		moveq.l #$00,d0
		move.b  $0034(a1),d0
		sub.w   d0,$0032(a0)
		bmi.s   loc_00F0DE
		moveq.l #$d5,d7
		jsr     sub_01069E(pc)
		moveq.l #$04,d0
		jsr     sub_0096C0(pc)
		move.b  #$03,$000A(a0)
		bclr.b  #$02,$0001(a0)
		move.b  #$80,$0050(a0)
loc_00F0AE:
		subq.b  #$01,$0050(a0)
		beq.s   loc_00F0D0
		jsr     sub_0092D0(pc)
		beq.s   loc_00F0DC
		movea.w $003E(a0),a1
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		bpl.s   loc_00F0CA
		neg.w   d0
loc_00F0CA:
		cmpi.w  #$0050,d0
		bcs.s   loc_00F0DC
loc_00F0D0:
		move.w  #$0800,$0030(a0)
		bset.b  #$02,$0031(a0)
loc_00F0DC:
		rts
loc_00F0DE:
		move.w  #$0300,$0030(a0)
		rts
