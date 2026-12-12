; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F9F0: 00F9F0-00FA8E (traced: reached by the static sweep)

sub_00F9F0:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00FA4A
		bset.b  #$02,$0001(a0)
		moveq.l #$1C,d0
		jsr     sub_0096C0(pc)
		move.l  #$FFF00000,$0024(a0)
		move.w  ($E002).w,d0
		addi.w  #$00A0,d0
		sub.w   $0010(a0),d0
		bpl.s   loc_00FA1C
		neg.w   d0
loc_00FA1C:
		andi.w  #$00FF,d0
		lsr.w   #$06,d0
		move.b  data_00FA8E(pc,d0.w),d0
		ext.w   d0
		bclr.b  #$06,$0031(a0)
		beq.s   loc_00FA3A
		btst.b  #$01,$0009(a0)
		bne.s   loc_00FA44
		bra.s   loc_00FA46
loc_00FA3A:
		movea.w $0070(a0),a1
		tst.b   $0077(a1)
		beq.s   loc_00FA46
loc_00FA44:
		neg.w   d0
loc_00FA46:
		move.w  d0,$001C(a0)
loc_00FA4A:
		btst.b  #$02,$0001(a0)
		beq.s   loc_00FA60
		cmpi.b  #$05,$000A(a0)
		bne.s   loc_00FA60
		bclr.b  #$02,$0001(a0)
loc_00FA60:
		jsr     sub_009F56(pc)
		jsr     sub_00973E(pc)
		beq.s   loc_00FA8C
		move.w  #$0100,$0030(a0)
		movea.w $0042(a0),a1
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		bpl.s   loc_00FA80
		neg.w   d0
loc_00FA80:
		cmpi.w  #$0030,d0
		bcc.s   loc_00FA8C
		move.w  #$0E00,$0030(a0)
loc_00FA8C:
		rts
