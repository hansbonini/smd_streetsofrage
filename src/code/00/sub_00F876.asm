; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F876: 00F876-00F93C (traced: reached by the static sweep)

sub_00F876:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F8CE
		jsr     sub_0096EC(pc)
		beq.w   sub_00F914
		bset.b  #$02,$0001(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.b  #$01,$000A(a0)
		move.w  #$0301,$000C(a0)
		move.w  #$0400,$0064(a0)
		jsr     sub_00F996(pc)
		bne.w   sub_00F914
		cmpi.b  #$02,$000A(a0)
		bne.s   loc_00F8CE
		jsr     sub_0096EC(pc)
		beq.s   sub_00F914
		movea.w $0072(a0),a1
		move.w  $0042(a0),$0042(a1)
		movea.w $0074(a0),a1
		move.w  $0042(a0),$0042(a1)
loc_00F8CE:
		jsr     sub_00A9BA(pc)
		bmi.s   sub_00F914
		movea.w $0070(a0),a1
		cmpi.b  #$07,$0076(a1)
		beq.s   loc_00F92E
		bsr.s   sub_00F93C
		moveq.l #$00,d0
		jsr     sub_009E4C(pc)
		jsr     sub_009604(pc)
		beq.s   loc_00F916
		move.w  $0060(a0),$0010(a0)
		bclr.b  #$02,$0001(a0)
		move.b  #$01,$000D(a0)
		movea.w $0070(a0),a1
		moveq.l #$00,d0
		move.b  $0040(a0),d0
		bset.b  d0,$0076(a1)
		move.w  #$0F00,$0030(a0)
sub_00F914:
		rts
loc_00F916:
		bset.b  #$02,$0001(a0)
		movea.w $0070(a0),a1
		moveq.l #$00,d0
		move.b  $0040(a0),d0
		bclr.b  d0,$0076(a1)
		jmp     sub_009E68(pc)
loc_00F92E:
		move.w  #$0800,$0030(a0)
		bset.b  #$03,$0031(a0)
		rts
