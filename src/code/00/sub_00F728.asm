; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F728: 00F728-00F7C0 (traced: reached by the static sweep)

sub_00F728:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F74E
		bset.b  #$02,$0001(a0)
		move.w  #$0202,$000C(a0)
		move.b  #$02,$0051(a0)
		move.b  #$30,$0050(a0)
		move.b  #$50,$0054(a0)
loc_00F74E:
		jsr     sub_00F7C0(pc)
		bmi.s   loc_00F7AC
		btst.b  #$01,$0031(a0)
		bne.s   loc_00F77E
		subq.b  #$01,$0054(a0)
		beq.s   loc_00F7B4
		btst.b  #$03,$0031(a0)
		beq.s   loc_00F7AC
		bset.b  #$01,$0031(a0)
		move.w  #$0014,d0
		jsr     sub_0096C0(pc)
		bclr.b  #$02,$0001(a0)
loc_00F77E:
		btst.b  #$04,$0031(a0)
		beq.s   loc_00F7AE
		bset.b  #$02,$0001(a0)
		cmpi.b  #$03,$000A(a0)
		bne.s   loc_00F7AC
		subq.b  #$01,$0051(a0)
		beq.s   loc_00F7B4
		bclr.b  #$04,$0031(a0)
		move.b  #$00,$000A(a0)
		bclr.b  #$02,$0001(a0)
loc_00F7AC:
		rts
loc_00F7AE:
		subq.b  #$01,$0050(a0)
		bne.s   loc_00F7AC
loc_00F7B4:
		move.w  #$0100,$0030(a0)
		clr.b   $0052(a0)
		rts
