; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000784: 000784-000810 (confirmed: executed in the CDL runs)

sub_000784:
		bset.b  #$01,($FA05).w
		bne.s   loc_0007C8
		movea.l ($FC14).w,a2
loc_000790:
		move.w  (a2)+,d0
		move.l  a2,($FC14).w
		cmpi.w  #$0099,d0
		beq.w   loc_0007F0
		move.b  $0004(a2),d3
		andi.w  #$0003,d3
		cmp.b   ($FB5B).w,d3
		bhi.s   loc_0007BA
		bclr.b  #$07,(a2)
		beq.s   loc_0007C0
		cmpi.b  #$03,($FF38).w
		beq.s   loc_0007C0
loc_0007BA:
		lea     $0006(a2),a2
		bra.s   loc_000790
loc_0007C0:
		andi.w  #$7FFF,d0
		move.w  d0,($FB16).w
loc_0007C8:
		subq.w  #$0001,($FB16).w
		bne.s   loc_0007EE
		move.w  #$0001,($FB16).w
		jsr     sub_000E46(pc)
		bne.w   loc_0007EE
		bclr.b  #$01,($FA05).w
		movea.l ($FC14).w,a2
		jsr     sub_000C60(pc)
		move.l  a2,($FC14).w
loc_0007EE:
		rts
loc_0007F0:
		btst.b  #$06,($FA72).w
		bne.s   loc_000800
		btst.b  #$04,($FA72).w
		bne.s   loc_000808
loc_000800:
		move.w  #$0006,($FB14).w
		rts
loc_000808:
		move.w  #$0016,($FB14).w
		rts
