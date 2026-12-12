; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0056F6: 0056F6-005768 (traced: reached by the static sweep)

sub_0056F6:
		cmpa.w  #$B800,a0
		bne.s   loc_005702
		jsr     sub_005620(pc)
		bra.s   loc_005706
loc_005702:
		jsr     sub_00563E(pc)
loc_005706:
		jsr     sub_005768(pc)
		ori.b   #$41,$0001(a0)
		lea     ($00FF605A).l,a2
		lea     ($FF0C).w,a1
		cmpa.w  #$B800,a0
		beq.s   loc_005728
		lea     $0034(a2),a2
		lea     ($FF14).w,a1
loc_005728:
		move.l  #$07CE07C1,(a2)+
		move.l  #$07CD07C5,(a2)+
		move.w  #$07E8,$0008(a2)
		clr.l   $0060(a0)
		clr.l   $006A(a0)
		clr.w   $006E(a0)
		clr.l   (a1)
		jsr     sub_0058E0(pc)
		move.l  #$000C000C,$0064(a0)
		moveq.l #$00,d0
		cmpa.w  #$B800,a0
		beq.s   loc_00575E
		moveq.l #$01,d0
loc_00575E:
		bclr.b  d0,($FF18).w
		addq.b  #$01,$0030(a0)
		rts
