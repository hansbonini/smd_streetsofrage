; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017F2E: 017F2E-017F9C (confirmed: executed in the CDL runs)

sub_017F2E:
		bclr.b  #$07,$0040(a0)
		move.b  $0040(a0),d1
		beq.s   loc_017F6A
		move.b  $0000(a0),d0
		moveq.l #$1F,d7
		lea     ($B900).w,a6
loc_017F44:
		cmp.b   (a6),d0
		bne.s   loc_017F62
		cmpa.l  a0,a6
		beq.s   loc_017F62
		move.b  #$02,$005D(a0)
		move.w  a6,$005E(a0)
		move.b  #$01,$005D(a6)
		move.w  a0,$005E(a6)
		bra.s   loc_017F6A
loc_017F62:
		lea     $0080(a6),a6
		dbf     d7,loc_017F44
loc_017F6A:
		btst.b  #$06,($FA05).w
		beq.s   loc_017F9A
		move.b  $0041(a0),d2
		tst.b   d1
		bne.s   loc_017F84
		move.b  d2,d3
		addq.b  #$01,d3
		cmp.b   ($F50F).w,d3
		beq.s   loc_017F88
loc_017F84:
		move.b  d2,($F50F).w
loc_017F88:
		tst.b   d1
		bne.s   loc_017F92
		move.w  a0,($F502).w
		rts
loc_017F92:
		move.w  a0,($F508).w
		clr.b   $0040(a0)
loc_017F9A:
		rts
