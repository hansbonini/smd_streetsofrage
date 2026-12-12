; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001BDC: 001BDC-001C2E (confirmed: executed in the CDL runs)

sub_001BDC:
		cmpi.b  #$06,$0030(a0)
		bcc.s   loc_001C08
		tst.b   $005C(a0)
		beq.s   loc_001C2C
		move.b  #$06,$0030(a0)
		moveq.l #$18,d0
		cmpi.b  #$01,$0050(a0)
		beq.s   loc_001BFC
		addq.w  #$0002,d0
loc_001BFC:
		jsr     sub_001C2E(pc)
		moveq.l #$a6,d7
		jmp     (sub_01069E).l
loc_001C08:
		tst.b   $005C(a0)
		bne.s   loc_001C2C
		clr.l   $0024(a0)
		move.w  #$00C0,$0018(a0)
		move.b  #$02,$0030(a0)
		moveq.l #$00,d0
		cmpi.b  #$01,$0050(a0)
		beq.s   loc_001BFC
		addq.w  #$0002,d0
		bra.s   loc_001BFC
loc_001C2C:
		rts
