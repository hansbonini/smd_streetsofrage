; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F7D8: 00F7D8-00F876 (traced: reached by the static sweep)

sub_00F7D8:
		jsr     sub_00937A(pc)
		beq.w   loc_00F874
		move.w  a0,$0070(a0)
		move.b  #$02,$0040(a0)
		move.w  #$0800,$0030(a0)
		moveq.l #$01,d7
loc_00F7F2:
		jsr     (sub_000E46).l
		move.b  #$2A,$0000(a1)
		bset.b  #$03,$0001(a1)
		jsr     sub_009328(pc)
		move.l  $0004(a0),$0004(a1)
		move.w  $000E(a0),$000E(a1)
		move.w  $0042(a0),$0042(a1)
		move.w  $0032(a0),$0032(a1)
		move.w  $0070(a0),$0070(a1)
		move.b  $0041(a0),$0041(a1)
		move.b  $0049(a0),$0049(a1)
		move.b  $0039(a0),$0039(a1)
		move.l  $0066(a0),$0066(a1)
		moveq.l #$20,d0
		moveq.l #$00,d1
		add.b   d7,$0041(a1)
		move.b  d7,$0040(a1)
		bne.s   loc_00F850
		moveq.l #$40,d0
		moveq.l #$02,d1
loc_00F850:
		cmpi.w  #$0004,($FF02).w
		bne.s   loc_00F85E
		bset.b  #$04,$0001(a1)
loc_00F85E:
		add.w   d0,$0010(a1)
		move.w  #$0800,$0030(a1)
		addq.w  #$0001,($FB1E).w
		move.w  a1,$72(a0,d1.w)
		dbf     d7,loc_00F7F2
loc_00F874:
		rts
