; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0132C4: 0132C4-013356 (traced: reached by the static sweep)

sub_0132C4:
		andi.b  #$FB,$0001(a0)
		movea.w $005C(a0),a1
		moveq.l #$01,d7
		btst.b  #$01,$0009(a1)
		beq.s   loc_0132DA
		moveq.l #$FF,d7
loc_0132DA:
		cmpi.b  #$02,$0050(a1)
		bne.s   loc_0132E4
		neg.w   d7
loc_0132E4:
		move.w  d7,$0058(a0)
		movea.l $0004(a0),a1
		move.w  #$23B6,$000E(a0)
		moveq.l #$1C,d0
		tst.w   d7
		bpl.s   loc_0132FA
		moveq.l #$1E,d0
loc_0132FA:
		jsr     (sub_00B1A2).l
		addq.b  #$01,$000A(a0)
		move.b  #$01,$005B(a0)
		jsr     (sub_0095CE).l
		jsr     sub_012AEA(pc)
		moveq.l #$02,d0
		move.w  $0058(a0),d7
		jsr     sub_015220(pc)
		move.l  #$00000000,$0020(a0)
		move.l  #$FFF60000,$0024(a0)
		move.l  #$00012000,$0062(a0)
		move.l  #$00040000,$001C(a0)
		move.l  #$00004000,$005E(a0)
		tst.w   $0058(a0)
		bpl.s   loc_013354
		neg.l   $001C(a0)
		neg.l   $005E(a0)
loc_013354:
		rts
