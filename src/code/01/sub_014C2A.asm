; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014C2A: 014C2A-014CA6 (traced: reached by the static sweep)

sub_014C2A:
		jsr     sub_0154E0(pc)
		tst.w   d7
		beq.s   loc_014C34
		rts
loc_014C34:
		moveq.l #$10,d0
		jsr     sub_012A78(pc)
		btst.l  #$01,d7
		beq.s   loc_014C82
		jsr     (sub_00B20E).l
		moveq.l #$01,d0
		jsr     (sub_01569C).l
		tst.w   $001C(a0)
		bmi.s   loc_014C5E
		cmpi.w  #$01C0,$0028(a0)
		bge.s   loc_014C66
		rts
loc_014C5E:
		cmpi.w  #$0080,$0028(a0)
		bgt.s   loc_014C80
loc_014C66:
		jsr     sub_01577C(pc)
		jsr     sub_01566E(pc)
		move.w  #$0001,$0054(a0)
		move.b  #$00,$005B(a0)
		move.b  #$02,$0030(a0)
loc_014C80:
		rts
loc_014C82:
		andi.b  #$FB,$0001(a0)
		move.w  #$0001,$000A(a0)
		move.w  #$0002,$0054(a0)
		move.b  #$02,$005B(a0)
		movea.w $0050(a0),a1
		move.b  #$01,$0058(a1)
		rts
