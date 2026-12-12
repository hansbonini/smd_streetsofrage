; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014D3A: 014D3A-014DB0 (traced: reached by the static sweep)

sub_014D3A:
		jsr     sub_012A4E(pc)
		move.w  d7,$0058(a0)
		move.w  #$23FE,d1
		moveq.l #$18,d0
		jsr     sub_01572A(pc)
		jsr     sub_015704(pc)
		andi.b  #$FB,$0001(a0)
		move.b  #$00,$005A(a0)
		move.b  #$01,$005B(a0)
		movea.w $0050(a0),a1
		ori.b   #$01,$0001(a1)
		andi.b  #$FB,$0001(a1)
		move.b  #$04,$0030(a1)
		move.w  $0058(a0),$0058(a1)
		movea.w $005C(a0),a1
		move.b  #$01,$007C(a1)
		move.b  #$02,$007D(a1)
		move.l  $0010(a0),$0010(a1)
		move.l  $0014(a0),$0014(a1)
		addq.w  #$0001,$0014(a1)
		move.l  $0018(a0),$0018(a1)
		jsr     sub_014E5E(pc)
		moveq.l #$01,d0
		jmp     (sub_01569C).l
