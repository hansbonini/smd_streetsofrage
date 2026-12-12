; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017132: 017132-0171CC (traced: reached by the static sweep)

sub_017132:
		bclr.b  #$00,$006A(a0)
		bne.w   loc_01700E
		tst.b   $0060(a0)
		beq.s   loc_01714C
		btst.b  #$01,$0009(a1)
		beq.s   loc_017168
		bra.s   loc_017154
loc_01714C:
		btst.b  #$01,$0009(a1)
		bne.s   loc_017168
loc_017154:
		cmpi.w  #$00E0,$0050(a0)
		bcc.s   loc_017168
		cmpi.w  #$0014,$0052(a0)
		bcc.s   loc_017168
		jmp     loc_016E88(pc)
loc_017168:
		movea.w $006E(a0),a2
		tst.b   (a2)
		beq.w   loc_01700E
		cmpi.b  #$02,$0030(a2)
		bne.w   loc_017088
		move.w  $0014(a0),d1
		sub.w   $0052(a2),d1
		beq.s   loc_01719C
		bcc.s   loc_017192
		move.l  #$00010000,$0020(a0)
		bra.s   loc_0171A0
loc_017192:
		move.l  #$FFFF0000,$0020(a0)
		bra.s   loc_0171A0
loc_01719C:
		clr.l   $0020(a0)
loc_0171A0:
		move.w  $0010(a0),d1
		btst.b  #$01,$0009(a0)
		bne.s   loc_0171B2
		addi.w  #$0018,d1
		bra.s   loc_0171B6
loc_0171B2:
		subi.w  #$0018,d1
loc_0171B6:
		sub.w   $0010(a2),d1
		bpl.s   loc_0171BE
		neg.w   d1
loc_0171BE:
		cmpi.w  #$0008,d1
		bcc.w   loc_017088
		bsr.s   sub_0171F8
		jmp     loc_01700E(pc)
