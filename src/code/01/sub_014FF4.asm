; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014FF4: 014FF4-015048 (traced: reached by the static sweep)

sub_014FF4:
		cmpi.w  #$0000,$0024(a0)
		blt.s   loc_015032
		moveq.l #$30,d0
		move.l  #$00040000,$001C(a0)
		tst.w   $0058(a0)
		bpl.s   loc_015012
		neg.w   d0
		neg.l   $001C(a0)
loc_015012:
		add.w   d0,$0010(a0)
		move.l  #$00028000,$0024(a0)
		move.l  #$00012000,$0062(a0)
		addq.b  #$01,$000A(a0)
		move.b  #$02,$005B(a0)
		rts
loc_015032:
		move.l  $0062(a0),d0
		add.l   d0,$0024(a0)
		move.l  $005E(a0),d0
		add.l   d0,$001C(a0)
		jmp     (sub_00B20E).l
