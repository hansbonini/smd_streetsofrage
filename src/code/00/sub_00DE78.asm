; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00DE78: 00DE78-00DEC6 (confirmed: executed in the CDL runs)

sub_00DE78:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00DE98
		bclr.b  #$02,$0001(a0)
		moveq.l #$04,d0
		jsr     sub_0096C0(pc)
		move.b  #$03,$000A(a0)
		move.b  #$80,$0050(a0)
loc_00DE98:
		jsr     sub_0096EC(pc)
		subq.b  #$01,$0050(a0)
		beq.s   loc_00DEB8
		movea.w $0042(a0),a1
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		bpl.s   loc_00DEB2
		neg.w   d0
loc_00DEB2:
		cmpi.w  #$0050,d0
		bcc.s   loc_00DEC4
loc_00DEB8:
		move.w  #$0100,$0030(a0)
		move.b  #$00,$0040(a0)
loc_00DEC4:
		rts
