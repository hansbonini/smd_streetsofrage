; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009D16: 009D16-009DC0 (confirmed: executed in the CDL runs)

sub_009D16:
		bset.b  #$00,$0031(a0)
		bne.s   loc_009D6E
		andi.b  #$02,$0009(a0)
		ori.b   #$04,$0009(a0)
		move.b  #$02,$000A(a0)
		bclr.b  #$02,$0001(a0)
		move.w  #$0810,$0046(a0)
		movea.w $003E(a0),a1
		cmpa.w  #$B900,a1
		bcs.s   loc_009D56
		cmpa.w  #$C900,a1
		bcs.s   loc_009D52
		movea.w $0052(a1),a1
		bra.s   loc_009D56
loc_009D52:
		movea.w $003E(a1),a1
loc_009D56:
		cmpa.w  #$B800,a1
		beq.s   loc_009D6E
		cmpa.w  #$B880,a1
		beq.s   loc_009D68
		movea.w $0042(a0),a1
		bra.s   loc_009D56
loc_009D68:
		bset.b  #$07,$0039(a0)
loc_009D6E:
		jsr     sub_0092C8(pc)
		subq.b  #$01,$0047(a0)
		bne.s   loc_009D8A
		subq.b  #$01,$0046(a0)
		beq.s   loc_009D8C
		bchg.b  #$00,$0001(a0)
		move.b  #$03,$0047(a0)
loc_009D8A:
		rts
loc_009D8C:
		subq.w  #$0001,($FB1E).w
		btst.b  #$02,($FA05).w
		beq.s   loc_009DB8
		bsr.s   sub_009DC0
		btst.b  #$03,($FA05).w
		beq.s   loc_009DB8
		tst.w   ($FB1E).w
		bne.s   loc_009DB8
		btst.b  #$06,($FA05).w
		bne.s   loc_009DB8
		clr.b   ($FA05).w
		clr.w   ($FB14).w
loc_009DB8:
		jsr     sub_009E26(pc)
		jmp     loc_009E3E(pc)
