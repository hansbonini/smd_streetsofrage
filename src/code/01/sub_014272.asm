; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014272: 014272-014308 (traced: reached by the static sweep)

sub_014272:
		ori.b   #$44,$0001(a0)
		move.l  #SpriteMap_03468A,$0004(a0)
		move.w  #$225C,d1
		move.w  #$0024,d0
		jsr     sub_0140CE(pc)
		moveq.l #$00,d0
		moveq.l #$00,d1
		move.b  $0058(a0),d0
		lsl.w   #$03,d0
		lea     (data_0350FC).l,a1
		move.w  $00(a1,d0.w),d1
		lsl.l   #$05,d1
		move.l  d1,$001C(a0)
		moveq.l #$00,d1
		move.w  $02(a1,d0.w),d1
		lsl.l   #$04,d1
		move.l  d1,$0020(a0)
		moveq.l #$00,d1
		tst.b   $0059(a0)
		beq.s   loc_0142BE
		neg.l   $001C(a0)
loc_0142BE:
		move.b  #$01,$0030(a0)
		tst.b   $005A(a0)
		bne.s   loc_0142E2
		subi.w  #$0030,$0018(a0)
		move.l  #$FFFA0000,$0024(a0)
		move.l  #$0001C000,$0062(a0)
		rts
loc_0142E2:
		move.l  $001C(a0),d0
		asr.l   #$01,d0
		move.l  d0,$001C(a0)
		move.l  $0020(a0),d0
		asr.l   #$01,d0
		move.l  d0,$0020(a0)
		move.l  #$FFFC0000,$0024(a0)
		move.l  #$00002000,$0062(a0)
		rts
