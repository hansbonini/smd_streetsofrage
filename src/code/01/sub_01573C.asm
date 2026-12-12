; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01573C: 01573C-01577C (traced: reached by the static sweep)

sub_01573C:
		move.w  #$225C,d1
		moveq.l #$06,d0
		jsr     sub_01572A(pc)
		movem.l a0,-(a7)
		movea.w $0050(a0),a0
		andi.b  #$FE,$0001(a0)
		ori.b   #$0C,$0001(a0)
		moveq.l #$02,d0
		move.w  #$225C,$000E(a0)
		movea.l $0004(a0),a1
		jsr     (sub_00B1A2).l
		move.b  #$01,$0030(a0)
		movem.l (a7)+,a0
		moveq.l #$00,d0
		jmp     sub_01569C(pc)
