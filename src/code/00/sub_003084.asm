; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003084: 003084-003136 (confirmed: executed in the CDL runs)

sub_003084:
		btst.b  #$04,$0055(a0)
		beq.w   loc_003134
		jsr     sub_003136(pc)
		bne.w   loc_003132
		move.b  $0060(a0),d1
		moveq.l #$48,d0
		cmpi.b  #$0A,d1
		beq.s   loc_00311C
		cmpi.b  #$0B,d1
		beq.s   loc_00311C
		moveq.l #$44,d0
		cmpi.b  #$0C,d1
		beq.s   loc_00312E
		cmpi.b  #$09,d1
		bne.s   loc_0030C4
		movea.w $005E(a0),a1
		tst.b   $0054(a1)
		beq.s   loc_00312E
		moveq.l #$46,d0
		bra.s   loc_00312E
loc_0030C4:
		lea     ($B900).w,a1
		moveq.l #$1F,d7
		move.w  $0010(a0),d1
		move.w  $0014(a0),d2
		subi.w  #$000C,d2
		move.w  d2,d3
		addi.w  #$0018,d3
loc_0030DC:
		tst.b   $0000(a1)
		beq.s   loc_003124
		cmpi.b  #$16,$0000(a1)
		beq.s   loc_003124
		move.w  $0010(a1),d4
		sub.w   d1,d4
		bcs.s   loc_0030FC
		btst.b  #$00,$0030(a0)
		bne.s   loc_003124
		bra.s   loc_003106
loc_0030FC:
		btst.b  #$00,$0030(a0)
		beq.s   loc_003124
		neg.w   d4
loc_003106:
		cmpi.w  #$0090,d4
		bcc.s   loc_003124
		move.w  $0014(a1),d4
		cmp.w   d2,d4
		bcs.s   loc_003124
		cmp.w   d3,d4
		bcc.s   loc_003124
		moveq.l #$46,d0
		bra.s   loc_00312E
loc_00311C:
		moveq.l #$a7,d7
		jsr     sub_0035D6(pc)
		bra.s   loc_00312E
loc_003124:
		lea     $0080(a1),a1
		dbf     d7,loc_0030DC
		moveq.l #$44,d0
loc_00312E:
		jsr     sub_002DE6(pc)
loc_003132:
		moveq.l #$FF,d7
loc_003134:
		rts
