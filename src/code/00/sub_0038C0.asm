; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0038C0: 0038C0-003936 (confirmed: executed in the CDL runs)

sub_0038C0:
		btst.b  #$03,$0054(a0)
		bne.s   loc_0038E4
		btst.b  #$02,$0054(a0)
		beq.s   loc_003912
		bset.b  #$00,$0030(a0)
		bset.b  #$01,$0009(a0)
		move.l  #$FFFFA000,d0
		bra.s   loc_0038F6
loc_0038E4:
		bclr.b  #$00,$0030(a0)
		bclr.b  #$01,$0009(a0)
		move.l  #$00006000,d0
loc_0038F6:
		add.l   d0,$001C(a0)
		move.l  #$FFFC8000,d0
		cmp.l   $001C(a0),d0
		bge.s   loc_00390E
		neg.l   d0
		cmp.l   $001C(a0),d0
		bge.s   loc_003912
loc_00390E:
		move.l  d0,$001C(a0)
loc_003912:
		rts
loc_003914:
		btst.b  #$04,$0055(a0)
		beq.s   loc_003934
		bset.b  #$02,$0058(a0)
		move.b  $0030(a0),d0
		andi.w  #$00FE,d0
		addq.b  #$04,d0
		jsr     sub_002EE8(pc)
		jmp     sub_0035DC(pc)
loc_003934:
		rts
