; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D64C: 00D64C-00D6AC (confirmed: executed in the CDL runs)

sub_00D64C:
		lea     ($C900).w,a1
		moveq.l #$07,d7
loc_00D652:
		tst.b   $0000(a1)
		beq.s   loc_00D672
		lea     $0080(a1),a1
		dbf     d7,loc_00D652
		move.b  #$22,$0000(a0)
		clr.b   $0040(a0)
		move.w  #$0100,$0030(a0)
		rts
loc_00D672:
		movem.l d0/a0-a1,-(a7)
		movea.w a1,a0
		jsr     sub_0095E8(pc)
		tst.w   ($FB22).w
		beq.s   loc_00D686
		jsr     sub_0095E8(pc)
loc_00D686:
		movem.l (a7)+,d0/a0-a1
		move.b  d0,$0000(a1)
		bset.b  #$03,$0001(a1)
		move.w  a0,$0052(a1)
		move.w  a1,$006A(a0)
		move.b  #$01,$0051(a1)
		bset.b  #$03,$0048(a0)
		moveq.l #$00,d7
		rts
