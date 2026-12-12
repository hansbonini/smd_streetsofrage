; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013A7A: 013A7A-013AFA (traced: reached by the static sweep)

sub_013A7A:
		subq.w  #$0001,$0054(a0)
		move.w  $0054(a0),d0
		andi.w  #$0003,d0
		cmpi.w  #$0003,d0
		bne.s   loc_013A90
		jmp     loc_013A92(pc)
loc_013A90:
		rts
loc_013A92:
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		tst.w   d1
		bmi.s   loc_013AF4
		move.b  #$37,$0000(a1)
		move.l  $0010(a0),$0010(a1)
		move.l  $0014(a0),$0014(a1)
		move.l  $0018(a0),$0018(a1)
		move.b  #$01,$005A(a1)
		jsr     (sub_0104D8).l
		andi.b  #$07,d0
		move.b  d0,$0058(a1)
		jsr     (sub_0104D8).l
		andi.w  #$001F,d0
		sub.w   d0,$0018(a1)
		jsr     (sub_0104D8).l
		andi.w  #$003F,d0
		subi.w  #$0010,d0
		btst.b  #$01,$0009(a0)
		beq.s   loc_013AF4
		move.b  #$01,$0059(a1)
		neg.w   d0
loc_013AF4:
		add.w   d0,$0010(a1)
		rts
