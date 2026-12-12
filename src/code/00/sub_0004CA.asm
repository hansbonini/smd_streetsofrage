; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0004CA: 0004CA-000576 (confirmed: executed in the CDL runs)

sub_0004CA:
		bset.b  #$04,($FA72).w
		bne.s   loc_000542
		bsr.w   sub_000576
		tst.b   ($B800).w
		beq.s   loc_0004F4
		cmpi.b  #$01,($B800).w
		beq.s   loc_0004F4
		move.b  #$01,($FF22).w
		clr.b   ($B800).w
		bclr.b  #$00,($FF18).w
loc_0004F4:
		tst.b   ($B880).w
		beq.s   loc_000512
		cmpi.b  #$01,($B880).w
		beq.s   loc_000512
		move.b  #$01,($FF25).w
		clr.b   ($B880).w
		bclr.b  #$01,($FF18).w
loc_000512:
		tst.b   ($FF18).w
		bne.s   loc_00052A
		move.b  #$0F,($B880).w
		move.b  #$01,($B8B0).w
		move.b  #$FA,$0060(a0)
loc_00052A:
		move.b  #$01,($FA56).w
		move.b  #$0F,($FA60).w
		move.b  #$00,($FA63).w
		move.b  #$01,($FA65).w
loc_000542:
		btst.b  #$05,($FA72).w
		bne.s   loc_00056C
		btst.b  #$00,($FA72).w
		beq.s   loc_000574
		move.b  #$87,($F00A).w
		bset.b  #$05,($FA72).w
loc_00055E:
		bclr.b  #$01,($FA05).w
		move.w  #$0004,($FB14).w
		rts
loc_00056C:
		btst.b  #$02,($FA72).w
		bne.s   loc_00055E
loc_000574:
		rts
