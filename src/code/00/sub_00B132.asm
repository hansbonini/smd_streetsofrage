; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B132: 00B132-00B17E (confirmed: executed in the CDL runs)

sub_00B132:
		cmpa.w  #$D100,a0
		bcc.s   loc_00B178
		tst.b   $0000(a0)
		beq.s   loc_00B178
		cmpi.w  #$0016,($FF00).w
		bne.s   loc_00B178
		btst.b  #$06,$0001(a0)
		bne.s   loc_00B178
		btst.b  #$05,$0001(a0)
		bne.s   loc_00B178
		jsr     sub_007EA8(pc)
		bne.s   loc_00B178
		bset.b  #$05,$0001(a0)
		move.w  a0,$003E(a6)
		move.b  #$4A,$0000(a6)
		move.b  $0001(a0),d0
		andi.b  #$10,d0
		or.b    d0,$0001(a6)
loc_00B178:
		rts
loc_00B17A:
		jsr     sub_0095E8(pc)
