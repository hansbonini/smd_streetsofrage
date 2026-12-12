; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00EBAC: 00EBAC-00EC88 (confirmed: executed in the CDL runs)

sub_00EBAC:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00EC18
		jsr     sub_0092AC(pc)
		bne.w   loc_00EC6A
		jsr     sub_0096EC(pc)
		moveq.l #$a0,d7
		jsr     sub_01069E(pc)
		move.l  #$00070000,$001C(a0)
		move.l  #$FFFD0000,$0024(a0)
		bclr.b  #$02,$0001(a0)
		move.w  #$0014,d0
		jsr     sub_0096C0(pc)
		beq.s   loc_00EBEA
		neg.l   $001C(a0)
loc_00EBEA:
		move.b  #$01,$000D(a0)
		movea.w $0042(a0),a1
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		bpl.s   loc_00EC00
		neg.w   d0
loc_00EC00:
		cmpi.w  #$0030,d0
		bgt.s   loc_00EC18
		bset.b  #$01,$0031(a0)
		bset.b  #$02,$0001(a0)
		move.b  #$01,$000A(a0)
loc_00EC18:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00EC6A
		btst.b  #$01,$0031(a0)
		bne.s   loc_00EC42
		jsr     sub_009F56(pc)
		jsr     sub_00973E(pc)
		beq.s   loc_00EC6A
		moveq.l #$a1,d7
		jsr     sub_01069E(pc)
		bset.b  #$01,$0031(a0)
		bset.b  #$02,$0001(a0)
loc_00EC42:
		cmpi.b  #$03,$000A(a0)
		bne.s   loc_00EC6A
		jsr     sub_0104D8(pc)
		andi.b  #$03,d0
		tst.b   d0
		beq.s   loc_00EC6C
		cmpi.b  #$25,$0000(a0)
		bne.s   loc_00EC64
		cmpi.b  #$01,d0
		beq.s   loc_00EC7A
loc_00EC64:
		move.w  #$0100,$0030(a0)
loc_00EC6A:
		rts
loc_00EC6C:
		move.w  #$0C00,$0030(a0)
		bset.b  #$02,$0031(a0)
		rts
loc_00EC7A:
		move.w  #$0F00,$0030(a0)
		bset.b  #$01,$0031(a0)
		rts
