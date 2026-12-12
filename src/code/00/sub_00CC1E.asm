; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CC1E: 00CC1E-00CCAC (confirmed: executed in the CDL runs)

sub_00CC1E:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00CCA2
		move.w  #$0040,$0054(a0)
		moveq.l #$00,d0
		move.b  $0058(a0),d0
		cmpi.b  #$1C,d0
		bcc.s   loc_00CCA4
		mulu.w  #$0016,d0
		lea     (TextRows).l,a1
		btst.b  #$07,($00A10001).l
		bne.s   loc_00CC50
		lea     (TextRowsJapan).l,a1
loc_00CC50:
		lea     $00(a1,d0.w),a1
		move.w  $0050(a0),d0
		moveq.l #$15,d1
		moveq.l #$00,d2
		jsr     sub_00BA02(pc)
		lea     (TextRowBlank).l,a1
		move.w  $0052(a0),d0
		moveq.l #$15,d1
		moveq.l #$00,d2
		jsr     sub_00BA02(pc)
		addq.b  #$01,$0058(a0)
		move.w  $0050(a0),d0
		addi.w  #$0100,d0
		cmpi.w  #$E012,d0
		bcs.s   loc_00CC88
		move.w  #$C012,d0
loc_00CC88:
		move.w  d0,$0050(a0)
		move.w  $0052(a0),d0
		addi.w  #$0100,d0
		cmpi.w  #$E012,d0
		bcs.s   loc_00CC9E
		move.w  #$C012,d0
loc_00CC9E:
		move.w  d0,$0052(a0)
loc_00CCA2:
		rts
loc_00CCA4:
		move.b  #$02,$0030(a0)
		rts
