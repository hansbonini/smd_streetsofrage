; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072B08: 072B08-072B5E (confirmed: executed in the CDL runs)

sub_072B08:
		movea.l $0004(a3),a4
		btst.b  #$06,(a3)
		bne.w   loc_073762
		subq.b  #$01,$000E(a3)
		bne.s   loc_072B40
		cmpi.b  #$FD,(a4)
		beq.s   loc_072B2A
		btst.b  #$05,(a3)
		bne.s   loc_072B2A
		bclr.b  #$01,(a3)
loc_072B2A:
		bclr.b  #$05,(a3)
		move.b  #$00,($00FFF008).l
		jsr     sub_072B5E(pc)
		jsr     sub_0731BA(pc)
		rts
loc_072B40:
		btst.b  #$01,(a3)
		bne.s   loc_072B54
		jsr     sub_072BFE(pc)
		jsr     sub_072C1A(pc)
		jsr     sub_072C74(pc)
		rts
loc_072B54:
		bclr.b  #$05,(a3)
		jsr     sub_0731DE(pc)
		rts
