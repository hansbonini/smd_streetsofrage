; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004478: 004478-00450C (confirmed: executed in the CDL runs)

sub_004478:
		tst.w   ($FA1A).w
		bne.w   loc_004550
		btst.b  #$01,($B84B).w
		bne.w   loc_004550
		btst.b  #$01,($B8CB).w
		bne.w   loc_004550
		btst.b  #$01,($B859).w
		bne.w   loc_004550
		btst.b  #$01,($B8D9).w
		bne.w   loc_004550
		cmpi.b  #$03,($FF18).w
		bne.w   loc_004550
		lea     data_0045D4(pc),a4
		moveq.l #$00,d0
		move.b  ($B830).w,d0
		lsr.b   #$01,d0
		move.b  $00(a4,d0.w),d5
		bclr.l  #$07,d5
		tst.b   d5
		beq.w   loc_004550
		move.b  ($B8B0).w,d0
		lsr.b   #$01,d0
		move.b  $00(a4,d0.w),d6
		bclr.l  #$07,d6
		tst.b   d6
		beq.s   loc_004550
		bchg.b  #$00,($FA20).w
		beq.s   loc_0044FA
		lea     ($B800).w,a1
		lea     ($B880).w,a0
		bsr.s   sub_00450C
		lea     ($B800).w,a0
		lea     ($B880).w,a1
		bra.s   sub_00450C
loc_0044FA:
		lea     ($B800).w,a0
		lea     ($B880).w,a1
		bsr.s   sub_00450C
		lea     ($B800).w,a1
		lea     ($B880).w,a0
