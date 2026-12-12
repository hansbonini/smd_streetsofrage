; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016D40: 016D40-016DA0 (traced: reached by the static sweep)

sub_016D40:
		tst.b   $0066(a0)
		beq.s   loc_016D4C
		movea.w $0064(a0),a1
		rts
loc_016D4C:
		cmpi.b  #$02,($FF18).w
		bcs.s   loc_016D9A
		beq.s   loc_016D94
		move.w  $0010(a0),d0
		move.w  ($B810).w,d1
		sub.w   d0,d1
		bpl.s   loc_016D64
		neg.w   d1
loc_016D64:
		sub.w   ($B890).w,d0
		bpl.s   loc_016D6C
		neg.w   d0
loc_016D6C:
		cmpi.b  #$01,$005D(a0)
		bcs.s   loc_016D90
		beq.s   loc_016D84
		cmpi.w  #$0078,d1
		bcs.s   loc_016D94
		cmpi.w  #$0078,d0
		bcs.s   loc_016D9A
		bra.s   loc_016D90
loc_016D84:
		cmpi.w  #$0078,d0
		bcs.s   loc_016D9A
		cmpi.w  #$0078,d1
		bcs.s   loc_016D94
loc_016D90:
		cmp.w   d1,d0
		bcc.s   loc_016D9A
loc_016D94:
		lea     ($B880).w,a1
		rts
loc_016D9A:
		lea     ($B800).w,a1
		rts
