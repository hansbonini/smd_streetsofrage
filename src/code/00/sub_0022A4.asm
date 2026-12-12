; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0022A4: 0022A4-0022E0 (confirmed: executed in the CDL runs)

sub_0022A4:
		movea.w $004C(a0),a1
		cmpi.b  #$35,$0000(a1)
		bne.s   loc_0022DC
		cmpi.b  #$0A,$0030(a1)
		bne.s   loc_0022BE
		cmpa.w  $005C(a1),a0
		beq.s   loc_0022DC
loc_0022BE:
		clr.w   $004C(a0)
		move.b  $0060(a0),d1
		beq.s   loc_0022D2
		moveq.l #$30,d0
		jsr     sub_002DE6(pc)
		moveq.l #$FF,d7
		rts
loc_0022D2:
		moveq.l #$02,d0
		jsr     sub_002EE8(pc)
		moveq.l #$FF,d7
		rts
loc_0022DC:
		moveq.l #$00,d7
		rts
