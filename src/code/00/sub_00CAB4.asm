; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CAB4: 00CAB4-00CB36 (confirmed: executed in the CDL runs)

sub_00CAB4:
		subq.w  #$0001,$0056(a0)
		move.w  $0056(a0),d0
		andi.w  #$0003,d0
		cmpi.w  #$0003,d0
		bne.s   loc_00CACE
		move.w  #$FFA1,d7
		jsr     sub_01069E(pc)
loc_00CACE:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00CB1A
		move.w  #$0001,$0054(a0)
		movea.l $005E(a0),a1
		move.w  $0050(a0),d0
		move.w  #$0031,d2
		move.w  #$0100,d3
		moveq.l #$00,d7
		jsr     sub_00BA82(pc)
		tst.b   $0058(a0)
		beq.s   loc_00CB1A
		cmpi.b  #$02,$0058(a0)
		beq.s   loc_00CB1C
		move.l  #$00690001,d0
		jsr     sub_012B0A(pc)
		move.b  #$01,$0058(a1)
		move.b  #$00,$0058(a0)
		move.b  #$03,$0030(a0)
loc_00CB1A:
		rts
loc_00CB1C:
		move.w  #$003C,$0054(a0)
		move.b  #$00,$0058(a0)
		move.b  #$00,$005A(a0)
		move.b  #$04,$0030(a0)
		rts
