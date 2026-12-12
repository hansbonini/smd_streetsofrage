; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0186B0: 0186B0-018708 (traced: reached by the static sweep)

sub_0186B0:
		clr.b   ($FF20).w
		move.w  #$06C0,($00FF6020).l
		move.w  #$06C1,($00FF6070).l
		lea     data_0185D4(pc),a1
		jsr     sub_018532(pc)
		cmpi.w  #$0048,($FB4C).w
		bne.s   loc_0186E2
		btst.b  #$01,($FF18).w
		bne.s   loc_0186E2
		move.w  #$005E,($FB4C).w
loc_0186E2:
		lea     ($B800).w,a0
		lea     ($FF08).w,a1
		clr.b   $0000(a0)
		jsr     (sub_012730).l
		beq.s   loc_018706
		move.b  #$0F,$0000(a0)
		bset.b  #$07,$004B(a0)
		clr.b   $0030(a0)
loc_018706:
		rts
