; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00201E: 00201E-002096 (confirmed: executed in the CDL runs)

sub_00201E:
		jsr     sub_0039E8(pc)
		jsr     sub_004462(pc)
		cmpi.b  #$02,$007C(a0)
		bne.s   loc_00203A
		bset.b  #$00,$0059(a0)
		move.b  #$0A,$005C(a0)
loc_00203A:
		cmpi.b  #$1A,$0030(a0)
		bcc.s   loc_002074
		btst.b  #$04,$0055(a0)
		beq.s   loc_002074
		bset.b  #$05,$0058(a0)
		bne.s   loc_002074
		btst.b  #$00,$0059(a0)
		bne.s   loc_002074
		move.b  #$06,$000C(a0)
		move.b  #$01,$000D(a0)
		cmpi.b  #$01,$000A(a0)
		beq.s   loc_002074
		move.b  #$02,$000D(a0)
loc_002074:
		jsr     sub_00399A(pc)
		moveq.l #$03,d0
		cmpi.b  #$01,$0050(a0)
		bne.s   loc_00208C
		cmpi.b  #$1C,$0030(a0)
		bcs.s   loc_00208C
		moveq.l #$06,d0
loc_00208C:
		cmp.b   $000A(a0),d0
		beq.w   loc_002CD2
		rts
