; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010D2E: 010D2E-010DA6 (confirmed: executed in the CDL runs)

sub_010D2E:
		tst.b   ($F002).w
		bne.s   loc_010DA0
		moveq.l #$03,d7
		tst.b   ($FA46).w
		beq.s   loc_010D3E
		moveq.l #$00,d7
loc_010D3E:
		btst.b  #$00,($FF18).w
		beq.s   loc_010D56
		move.b  ($FC05).w,d0
		or.b    d0,($FA47).w
		btst.b  #$07,($FA47).w
		bne.s   loc_010D6E
loc_010D56:
		btst.b  #$01,($FF18).w
		beq.s   loc_010D98
		move.b  ($FC09).w,d0
		or.b    d0,($FA48).w
		btst.b  #$07,($FA48).w
		beq.s   loc_010D98
loc_010D6E:
		tst.b   ($FF2A).w
		beq.s   loc_010D8E
		tst.b   ($FA71).w
		bne.s   loc_010DA4
		bset.b  #$07,($FF2A).w
		move.b  #$01,($FA71).w
		move.w  #$0040,($FB0C).w
		bra.s   loc_010DA4
loc_010D8E:
		move.b  d7,($FA46).w
		move.b  #$BD,($F00A).w
loc_010D98:
		clr.b   ($FA47).w
		clr.b   ($FA48).w
loc_010DA0:
		tst.b   ($FA46).w
loc_010DA4:
		rts
