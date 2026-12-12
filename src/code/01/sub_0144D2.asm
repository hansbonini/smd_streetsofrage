; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0144D2: 0144D2-01455C (traced: reached by the static sweep)

sub_0144D2:
		bclr.b  #$00,($FA53).w
		ori.b   #$08,$0001(a0)
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$31,$0000(a1)
		move.w  a1,$0050(a0)
		move.l  #SpriteMap_034B94,$0004(a1)
		ori.b   #$40,$0001(a1)
		btst.b  #$04,$0001(a0)
		beq.s   loc_01450A
		bset.b  #$04,$0001(a1)
loc_01450A:
		jsr     sub_0145B6(pc)
		tst.b   $0041(a0)
		beq.s   loc_01452C
		btst.b  #$00,$0040(a0)
		bne.s   loc_01452C
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$39,$0000(a1)
		move.w  a0,$0050(a1)
loc_01452C:
		jsr     sub_01455C(pc)
		move.b  #$00,$005B(a0)
		move.b  #$01,$0030(a0)
		move.l  #SpriteMap_034B94,$0004(a0)
		jsr     sub_0129F8(pc)
		move.l  #$00040000,$001C(a0)
		move.l  #$00030000,$0020(a0)
		jmp     sub_01577C(pc)
