; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007392: 007392-007424 (traced: reached by the static sweep)

sub_007392:
		jsr     sub_006AD0(pc)
		beq.w   loc_007422
		cmpi.b  #$45,$0000(a0)
		bne.s   loc_0073C4
		tst.b   $0040(a0)
		beq.s   loc_0073C4
		cmpi.b  #$03,d7
		bne.s   loc_0073BA
		move.b  #$01,$007C(a1)
		move.b  #$01,$007D(a1)
loc_0073BA:
		andi.b  #$FE,$003A(a0)
		bsr.s   sub_007424
		bra.s   loc_0073DC
loc_0073C4:
		cmpi.b  #$05,d7
		beq.s   loc_0073DC
		cmpi.b  #$03,d7
		beq.s   loc_00743A
		cmpi.b  #$01,d7
		beq.s   sub_007424
		cmpi.b  #$02,d7
		bne.s   loc_007422
loc_0073DC:
		jsr     sub_007E54(pc)
		moveq.l #$FA,d5
		moveq.l #$C5,d7
		cmpi.b  #$45,$0000(a0)
		bne.s   loc_0073F0
		moveq.l #$F6,d5
		moveq.l #$C2,d7
loc_0073F0:
		move.w  d5,$0024(a0)
		cmpi.b  #$1C,$0000(a0)
		bne.s   loc_0073FE
		moveq.l #$B7,d7
loc_0073FE:
		jsr     sub_006ACA(pc)
		move.w  data_007444(pc,d6.w),$001C(a0)
		move.b  #$02,$0030(a0)
		moveq.l #$02,d0
		cmpi.b  #$45,$0000(a0)
		beq.s   loc_00741A
		add.w   d6,d0
loc_00741A:
		movea.l $0004(a0),a1
		jmp     sub_00B1A2(pc)
loc_007422:
		rts
