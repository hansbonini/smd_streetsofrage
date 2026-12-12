; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CB5C: 00CB5C-00CBE0 (confirmed: executed in the CDL runs)

sub_00CB5C:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00CB8A
		move.w  $0054(a0),d0
		andi.w  #$000F,d0
		cmpi.w  #$0008,d0
		bne.s   loc_00CB88
		move.w  #$014D,d1
		addi.b  #$80,$005A(a0)
		beq.s   loc_00CB80
		move.w  #$004D,d1
loc_00CB80:
		move.w  $0050(a0),d0
		jsr     sub_00BAFE(pc)
loc_00CB88:
		rts
loc_00CB8A:
		move.w  #$014D,d1
		move.w  $0050(a0),d0
		jsr     sub_00BAFE(pc)
		move.w  #$0001,$0054(a0)
		move.b  #$02,$0030(a0)
		move.w  #$014D,$005A(a0)
		rts
loc_00CBAA:
		moveq.l #$00,d0
		move.b  $0059(a0),d0
		add.w   d0,d0
		move.w  data_00CBE0(pc,d0.w),$0050(a0)
		move.w  $0050(a0),$0052(a0)
		add.w   d0,d0
		lea     (data_03F9F2).l,a1
		move.l  $00(a1,d0.w),$005E(a0)
		move.b  #$00,$0058(a0)
		move.w  #$0001,$0054(a0)
		move.w  #$014D,$005A(a0)
		rts
