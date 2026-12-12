; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014BDE: 014BDE-014C2A (traced: reached by the static sweep)

sub_014BDE:
		ori.b   #$04,$0001(a0)
		move.w  #$225C,d1
		moveq.l #$0A,d0
		jsr     sub_01572A(pc)
		move.l  #$00000000,$0020(a0)
		move.l  #$FFF40000,$001C(a0)
		jsr     sub_01566E(pc)
		move.b  #$01,$005B(a0)
		move.b  #$00,$0066(a0)
		jsr     (sub_0097CE).l
		bne.s   loc_014C1C
		move.b  #$01,$0066(a0)
loc_014C1C:
		movea.w $0050(a0),a1
		move.b  #$02,$0030(a1)
		jmp     loc_0156CC(pc)
