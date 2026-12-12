; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072DCE: 072DCE-072E74 (confirmed: executed in the CDL runs)

sub_072DCE:
		move.w  d0,-(a7)
		move.b  #$27,d0
		move.b  #$00,d1
		jsr     sub_073286(pc)
		move.w  (a7)+,d0
		subi.b  #$a0,d0
		lea     (EffectTable).l,a0
		jsr     sub_072F82(pc)
		move.w  (a0),d0
		ext.l   d0
		add.l   a0,d0
		move.l  d0,($00FFF018).l
		moveq.l #$00,d0
		moveq.l #$00,d1
		movea.l a0,a5
		move.b  $0003(a0),d0
		subq.b  #$02,d0
		lsl.b   #$02,d0
		andi.w  #$00FF,d0
		lea     (SoundMusicSlots).l,a4
		movea.l $00(a4,d0.w),a3
		bset.b  #$00,(a3)
		lea     (SoundEffectSlots).l,a4
		movea.l $00(a4,d0.w),a1
		movea.l a1,a2
		move.w  #$000B,d7
loc_072E28:
		move.l  #$00000000,(a2)+
		dbf     d7,loc_072E28
		move.w  $0004(a0),d0
		move.w  d0,d1
		ext.l   d1
		add.l   a0,d1
		move.l  d1,$0004(a1)
		move.b  #$80,(a1)
		move.b  $0003(a5),d5
		move.b  d5,$0001(a1)
		move.b  #$01,$0002(a1)
		move.b  $0002(a5),d5
		move.b  d5,$0003(a1)
		move.b  #$C0,$0014(a1)
		move.b  #$01,$000E(a1)
		move.b  #$30,$000C(a1)
		jsr     sub_073102(pc)
		bra.w   loc_072F72
