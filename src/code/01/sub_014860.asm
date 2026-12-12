; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014860: 014860-0148BA (traced: reached by the static sweep)

sub_014860:
		jsr     sub_01577C(pc)
		andi.b  #$FB,$0001(a0)
		movea.w $0050(a0),a1
		andi.b  #$FB,$0001(a1)
		jsr     sub_012AEA(pc)
		moveq.l #$18,d0
		bset.b  #$01,$0009(a0)
		btst.b  #$01,$0009(a1)
		beq.s   loc_014890
		bclr.b  #$01,$0009(a0)
		neg.w   d0
loc_014890:
		add.w   d0,$0010(a0)
		jsr     (sub_00AD2A).l
		move.w  d6,$0018(a0)
		move.w  #$0000,$001A(a0)
		jsr     sub_015704(pc)
		move.w  #$0028,$0054(a0)
		move.b  #$01,$005B(a0)
		moveq.l #$00,d0
		jmp     sub_01569C(pc)
