; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015362: 015362-0153C8 (traced: reached by the static sweep)

sub_015362:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_0153C6
		move.w  #$000A,$0054(a0)
		move.w  #$FFFE,$0058(a0)
		neg.l   $001C(a0)
		andi.b  #$FB,$0001(a0)
		move.w  #$2343,d1
		moveq.l #$24,d0
		jsr     sub_01572A(pc)
		addq.b  #$01,$000A(a0)
		move.l  #$00000000,$0020(a0)
		move.b  #$03,$005B(a0)
		move.w  #$00A0,$0018(a0)
		move.w  #$0000,$001A(a0)
		move.w  #$FFA3,d7
		jsr     (sub_01069E).l
		movea.w $0050(a0),a1
		ori.b   #$01,$0001(a1)
		andi.b  #$FB,$0001(a1)
		move.b  #$00,$000A(a1)
loc_0153C6:
		rts
