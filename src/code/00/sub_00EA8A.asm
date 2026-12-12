; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00EA8A: 00EA8A-00EB2A (confirmed: executed in the CDL runs)

sub_00EA8A:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00EABC
		moveq.l #$B2,d7
		jsr     sub_01069E(pc)
		move.w  #$0005,$001C(a0)
		move.w  #$FFF6,$0024(a0)
		bset.b  #$02,$0001(a0)
		moveq.l #$06,d0
		jsr     sub_00969E(pc)
		bne.s   loc_00EAB6
		neg.w   $001C(a0)
loc_00EAB6:
		move.w  #$0404,$000C(a0)
loc_00EABC:
		btst.b  #$02,$0031(a0)
		bne.s   loc_00EB08
		btst.b  #$01,$0031(a0)
		bne.s   loc_00EAE0
		cmpi.b  #$02,$000A(a0)
		bne.s   loc_00EAE0
		bset.b  #$01,$0031(a0)
		moveq.l #$20,d0
		jsr     sub_0096C0(pc)
loc_00EAE0:
		jsr     sub_009F56(pc)
		jsr     sub_00973E(pc)
		beq.s   loc_00EB28
		bset.b  #$02,$0031(a0)
		moveq.l #$04,d0
		jsr     sub_0096C0(pc)
		move.b  #$03,$000A(a0)
		bclr.b  #$02,$0001(a0)
		move.b  #$06,$0050(a0)
loc_00EB08:
		subq.b  #$01,$0050(a0)
		bne.s   loc_00EB28
		move.w  #$0B00,$0030(a0)
		btst.b  #$00,($FB09).w
		beq.s   loc_00EB28
		move.w  #$0E00,$0030(a0)
		bset.b  #$01,$0031(a0)
loc_00EB28:
		rts
