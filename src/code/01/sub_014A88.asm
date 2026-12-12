; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014A88: 014A88-014AEC (traced: reached by the static sweep)

sub_014A88:
		move.w  #$225C,d1
		moveq.l #$2E,d0
		jsr     sub_01572A(pc)
		move.w  #$0008,$0054(a0)
		move.b  #$01,$005B(a0)
		movem.l a0,-(a7)
		movea.w $0050(a0),a0
		andi.b  #$FA,$0001(a0)
		move.w  #$225C,$000E(a0)
		movea.l $0004(a0),a1
		move.w  #$0002,d0
		jsr     (sub_00B1A2).l
		movem.l (a7)+,a0
		jsr     sub_01566E(pc)
		jsr     sub_015704(pc)
		movea.w $0050(a0),a1
		bclr.b  #$01,$0009(a1)
		btst.b  #$01,$0009(a0)
		beq.s   loc_014AE4
		bset.b  #$01,$0009(a1)
loc_014AE4:
		moveq.l #$02,d0
		jmp     (sub_01569C).l
