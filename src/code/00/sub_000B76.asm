; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000B76: 000B76-000C28 (confirmed: executed in the CDL runs)

sub_000B76:
		bset.b  #$04,($FA05).w
		bne.s   loc_000B9A
		movea.l ($FC30).w,a6
		jsr     (sub_01053E).l
		bclr.b  #$05,($FA05).w
		bne.s   loc_000BA2
		move.w  ($FB38).w,d0
		jsr     (sub_008454).l
loc_000B9A:
		tst.l   ($DCD0).w
		bne.w   loc_000C08
loc_000BA2:
		jsr     sub_000E46(pc)
		bne.w   loc_000C08
		subq.b  #$01,($FA70).w
		movea.l ($FC28).w,a2
		jsr     sub_000C60(pc)
loc_000BB6:
		move.l  (a2)+,-$000A(a2)
		cmpi.b  #$99,-$000A(a2)
		beq.s   loc_000BC8
		move.w  (a2)+,-$0008(a2)
		bra.s   loc_000BB6
loc_000BC8:
		lea     ($FA62).w,a2
		moveq.l #$00,d0
		move.b  ($FB3A).w,d0
		ext.w   d0
		suba.w  d0,a2
		move.b  ($FB3B).w,(a2)
		addq.b  #$01,$0005(a2)
		lea     ($FA6A).w,a2
		moveq.l #$00,d0
		move.b  ($FB3C).w,d0
		adda.w  d0,a2
		move.b  ($FB3D).w,(a2)
		addq.b  #$01,$0003(a2)
		movea.l ($FC2C).w,a2
		cmpi.b  #$99,(a2)
		beq.s   loc_000C0A
		bclr.b  #$04,($FA05).w
		move.w  #$0008,($FB14).w
loc_000C08:
		rts
loc_000C0A:
		tst.w   ($FB1E).w
		beq.s   loc_000C1E
		bset.b  #$03,($FA05).w
		move.w  #$000C,($FB14).w
		rts
loc_000C1E:
		clr.b   ($FA05).w
		clr.w   ($FB14).w
		rts
