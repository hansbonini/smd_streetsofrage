; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014EAE: 014EAE-014F06 (traced: reached by the static sweep)

sub_014EAE:
		andi.b  #$FB,$0001(a0)
		move.w  #$225C,$000E(a0)
		moveq.l #$01,d7
		moveq.l #$2A,d0
		movea.w $005C(a0),a1
		btst.b  #$01,$0009(a1)
		bne.s   loc_014ECE
		moveq.l #$28,d0
		moveq.l #$FF,d7
loc_014ECE:
		move.w  d7,$0058(a0)
		movea.l $0004(a0),a1
		jsr     (sub_00B1A2).l
		jsr     sub_012AEA(pc)
		moveq.l #$00,d0
		jsr     sub_015220(pc)
		move.l  #$00000000,$0020(a0)
		move.w  #$001E,$0054(a0)
		move.b  #$01,$005B(a0)
		movea.w $0050(a0),a1
		ori.b   #$01,$0001(a1)
		rts
