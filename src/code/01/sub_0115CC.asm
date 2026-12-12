; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0115CC: 0115CC-01167E (confirmed: executed in the CDL runs)

sub_0115CC:
		tst.w   ($FA1A).w
		bne.w   loc_0116AA
		tst.b   ($FF25).w
		bne.w   loc_0116AA
		cmpi.w  #$0007,($FF02).w
		beq.w   loc_0116AA
		tst.b   ($FF2A).w
		bne.s   loc_0115F4
		tst.b   ($FC0A).w
		bne.w   sub_011682
loc_0115F4:
		btst.b  #$01,($FF18).w
		bne.w   loc_0116AA
		cmpi.b  #$0F,($B800).w
		bne.s   loc_01162A
		cmpi.b  #$0F,($B880).w
		beq.w   loc_0116AA
		move.w  #$06D7,d1
		lea     ($00FF6038).l,a1
		move.w  d1,(a1)+
		move.w  d1,(a1)+
		move.w  d1,(a1)+
		jsr     (sub_00563E).l
		bra.w   loc_0116AA
loc_01162A:
		cmpi.b  #$0F,($B880).w
		beq.s   loc_0116AA
		subq.b  #$01,($FA21).w
		bne.s   loc_0116AA
		move.b  #$08,($FA21).w
		btst.b  #$07,($FC08).w
		beq.s   loc_01168A
		tst.b   ($FA1A).w
		bne.s   loc_01168A
		bset.b  #$01,($FF18).w
		moveq.l #$00,d0
		move.b  ($FF1E).w,d0
		move.b  data_01167E(pc,d0.w),($B8D0).w
		move.b  data_01167E(pc,d0.w),($FF1F).w
		move.b  #$02,($FF24).w
		move.b  #$01,($B880).w
		bset.b  #$02,($B8D9).w
		bset.b  #$00,($B881).w
		bra.s   loc_011696
