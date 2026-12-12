; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015632: 015632-01566E (traced: reached by the static sweep)

sub_015632:
		sub.w   d0,$0032(a0)
		bgt.s   loc_015648
		move.b  #$00,$005B(a0)
		move.b  #$06,$0030(a0)
		jmp     sub_015604(pc)
loc_015648:
		rts
loc_01564A:
		btst.l  #$00,d7
		beq.s   loc_015658
		move.l  $0020(a0),d1
		add.l   d1,$0014(a0)
loc_015658:
		btst.l  #$01,d7
		beq.s   loc_015666
		move.l  $001C(a0),d1
		add.l   d1,$0010(a0)
loc_015666:
		moveq.l #$00,d0
		jmp     (sub_01569C).l
