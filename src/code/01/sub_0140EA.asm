; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0140EA: 0140EA-01417C (traced: reached by the static sweep)

sub_0140EA:
		move.w  #$FFB8,d7
		jsr     (sub_01069E).l
		jsr     (sub_0095CE).l
		move.l  #SpriteMap_03468A,$0004(a0)
		move.w  #$225C,d1
		move.w  #$0020,d0
		tst.b   $0059(a0)
		beq.s   loc_014114
		move.w  #$0022,d0
loc_014114:
		jsr     sub_0140CE(pc)
		ori.b   #$40,$0001(a0)
		moveq.l #$00,d0
		moveq.l #$00,d1
		move.b  $0058(a0),d0
		lsl.w   #$03,d0
		lea     (data_0350FC).l,a1
		move.w  $00(a1,d0.w),d1
		lsl.l   #$08,d1
		move.l  d1,$001C(a0)
		moveq.l #$00,d1
		move.w  $02(a1,d0.w),d1
		lsl.l   #$08,d1
		move.l  d1,$0020(a0)
		moveq.l #$00,d1
		move.w  $04(a1,d0.w),d1
		move.b  d1,$000A(a0)
		move.b  $07(a1,d0.w),d1
		ext.w   d1
		add.w   d1,$0014(a0)
		move.b  $06(a1,d0.w),d1
		tst.b   $0059(a0)
		beq.s   loc_014168
		neg.b   d1
		neg.l   $001C(a0)
loc_014168:
		ext.w   d1
		add.w   d1,$0010(a0)
		subi.w  #$0030,$0018(a0)
		move.b  #$01,$0030(a0)
		rts
