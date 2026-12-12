; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016A60: 016A60-016AEC (traced: reached by the static sweep)

sub_016A60:
		tst.w   $0054(a0)
		bne.s   loc_016AD0
		subi.w  #$000A,$0032(a0)
		bgt.s   loc_016A84
		jsr     sub_0166D4(pc)
		move.l  #$FFFC0000,$001C(a0)
		move.l  #$FFFB0000,$0024(a0)
		bra.s   loc_016A94
loc_016A84:
		move.l  #$FFFD0000,$001C(a0)
		move.l  #$FFFB0000,$0024(a0)
loc_016A94:
		clr.l   $0020(a0)
		bset.b  #$02,$0001(a0)
		move.b  #$02,$0063(a0)
		move.b  #$1E,$0062(a0)
		move.b  #$03,$0030(a0)
		clr.b   $0067(a0)
		move.w  #$0008,d0
		btst.b  #$01,$0009(a0)
		beq.s   loc_016AC8
		bset.l  #$01,d0
		neg.l   $001C(a0)
loc_016AC8:
		jsr     sub_01588A(pc)
		jmp     sub_017AB8(pc)
loc_016AD0:
		subq.w  #$0001,$0054(a0)
		tst.b   $0076(a0)
		beq.s   loc_016AE0
		subq.b  #$01,$0076(a0)
		beq.s   loc_016AE2
loc_016AE0:
		rts
loc_016AE2:
		move.l  $004C(a0),$0018(a0)
		jmp     sub_015868(pc)
