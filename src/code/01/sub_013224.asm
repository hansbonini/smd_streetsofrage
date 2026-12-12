; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013224: 013224-013272 (traced: reached by the static sweep)

sub_013224:
		andi.b  #$FB,$0001(a0)
		move.w  #$23B6,$000E(a0)
		moveq.l #$01,d7
		moveq.l #$16,d0
		movea.w $005C(a0),a1
		btst.b  #$01,$0009(a1)
		bne.s   loc_013244
		moveq.l #$FF,d7
		moveq.l #$14,d0
loc_013244:
		move.w  d7,$0058(a0)
		movea.l $0004(a0),a1
		jsr     (sub_00B1A2).l
		jsr     sub_012AEA(pc)
		moveq.l #$00,d0
		jsr     sub_015220(pc)
		move.l  #$00000000,$0020(a0)
		move.w  #$001E,$0054(a0)
		move.b  #$01,$005B(a0)
		rts
