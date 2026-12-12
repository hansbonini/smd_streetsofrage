; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A1DC: 00A1DC-00A240 (confirmed: executed in the CDL runs)

sub_00A1DC:
		movea.w $003E(a0),a1
		cmpi.b  #$01,$000A(a1)
		bne.s   loc_00A23E
		moveq.l #$B2,d7
		jsr     sub_01069E(pc)
		moveq.l #$00,d0
		movea.w $003E(a0),a1
		move.b  $0034(a1),d0
		sub.w   d0,$0032(a0)
		move.w  #$0300,$0030(a0)
		clr.b   $004B(a0)
		bset.b  #$00,$0031(a0)
		bclr.b  #$02,$0001(a0)
		move.b  #$00,$004A(a0)
		move.w  #$0003,$001C(a0)
		move.l  #$FFFB0000,$0024(a0)
		bclr.b  #$00,$0048(a0)
		moveq.l #$06,d0
		jsr     sub_00969E(pc)
		bne.s   loc_00A238
		neg.w   $001C(a0)
loc_00A238:
		move.b  #$02,$000A(a0)
loc_00A23E:
		rts
