; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012B94: 012B94-012C0A (traced: reached by the static sweep)

sub_012B94:
		move.l  #SpriteMap_03468A,$0004(a0)
		ori.b   #$40,$0001(a0)
		move.w  #$2130,d1
		moveq.l #$28,d0
		jsr     sub_0140CE(pc)
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$34,$0000(a1)
		move.w  a1,$0050(a0)
		move.l  $0010(a0),$0010(a1)
		subq.w  #$0008,$0010(a1)
		move.l  $0014(a0),$0014(a1)
		move.l  $0018(a0),$0018(a1)
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$38,$0000(a1)
		move.w  a1,$0052(a0)
		move.l  $0010(a0),$0010(a1)
		addq.w  #$0008,$0010(a1)
		move.l  $0014(a0),$0014(a1)
		addq.w  #$0008,$0014(a1)
		move.l  $0018(a0),$0018(a1)
		subi.w  #$0028,$0018(a0)
		move.b  #$01,$0030(a0)
		rts
