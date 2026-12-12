; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018708: 018708-018758 (traced: reached by the static sweep)

sub_018708:
		clr.b   ($FF23).w
		move.w  #$06C0,($00FF6054).l
		move.w  #$06C1,($00FF60A4).l
		lea     data_0185F0(pc),a1
		jsr     sub_018532(pc)
		lea     ($B880).w,a0
		lea     ($FF10).w,a1
		clr.b   $0000(a0)
		jsr     (sub_012730).l
		beq.s   loc_018750
		move.b  #$0F,$0000(a0)
		bset.b  #$07,$004B(a0)
		clr.b   $0030(a0)
loc_018748:
		move.w  #$005E,($FB4C).w
		rts
loc_018750:
		tst.b   ($B800).w
		bne.s   loc_018748
		rts
