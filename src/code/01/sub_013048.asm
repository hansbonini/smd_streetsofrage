; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013048: 013048-0130B8 (traced: reached by the static sweep)

sub_013048:
		moveq.l #$02,d0
		jsr     sub_012B0A(pc)
		move.b  #$0B,$0000(a1)
		move.l  $0010(a0),$0010(a1)
		move.l  $0014(a0),$0014(a1)
		move.l  $0018(a0),$0018(a1)
		jmp     sub_012B02(pc)
loc_01306A:
		cmpi.b  #$01,($B800).w
		beq.s   loc_013082
		cmpi.b  #$01,($B880).w
		beq.s   loc_013082
		andi.b  #$FB,$0001(a0)
		rts
loc_013082:
		bclr.b  #$00,($FA53).w
		beq.s   loc_0130B0
		tst.w   $0032(a0)
		ble.s   loc_0130B0
		cmpi.b  #$09,$0030(a0)
		beq.s   loc_0130B0
		cmpi.b  #$0A,$0030(a0)
		beq.s   loc_0130B0
		move.b  #$00,$005B(a0)
		move.b  #$09,$0030(a0)
		jsr     sub_013FB4(pc)
loc_0130B0:
		lea     jtbl_0130B8(pc),a1
		jmp     sub_012B3C(pc)
