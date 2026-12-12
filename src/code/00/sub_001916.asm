; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001916: 001916-0019E4 (confirmed: executed in the CDL runs)

sub_001916:
		move.b  $005A(a0),d0
		bne.w   loc_0019BA
		move.b  $0055(a0),d6
		beq.w   loc_0019BA
		andi.b  #$F0,d6
		bne.w   loc_0019BC
		move.b  $0055(a0),d6
		lea     data_0019E4(pc),a2
		andi.b  #$08,d6
		bne.s   loc_001940
		lea     data_0019EA(pc),a2
loc_001940:
		move.w  $0058(a0),d0
		add.w   d0,d0
		move.w  $00(a2,d0.w),d1
		cmpi.b  #$01,($FF18).w
		beq.s   loc_00196E
		lea     ($B800).w,a3
		cmpa.w  #$B800,a0
		bne.s   loc_001960
		lea     ($B880).w,a3
loc_001960:
		move.w  $0058(a3),d2
		eor.w   d1,d2
		bne.s   loc_00196E
		add.w   d1,d1
		move.w  $00(a2,d1.w),d1
loc_00196E:
		move.w  d1,$0058(a0)
		move.w  d0,d2
		add.w   d2,d2
		lea     data_001A02(pc),a1
		movea.l $00(a1,d2.w),a1
		clr.b   $005C(a1)
		lsl.w   #$02,d1
		lea     data_001A02(pc),a1
		movea.l $00(a1,d1.w),a1
		move.b  #$01,$005C(a1)
		lea     data_0019F0(pc,d0.w),a6
		jsr     (sub_01053E).l
		move.w  $0058(a0),d0
		add.w   d0,d0
		move.w  data_0019FC(pc,d0.w),$0010(a0)
		lea     data_0019F6(pc,d0.w),a6
		jsr     (sub_01053E).l
		moveq.l #$B9,d7
		jmp     (sub_01069E).l
loc_0019BA:
		rts
loc_0019BC:
		move.b  #$01,$005A(a0)
		addq.w  #$0001,($F908).w
		lea     ($FF1E).w,a2
		cmpa.w  #$B800,a0
		beq.s   loc_0019D4
		lea     ($FF1F).w,a2
loc_0019D4:
		move.w  $0058(a0),d0
		move.b  data_001A0E(pc,d0.w),(a2)
		moveq.l #$BA,d7
		jmp     (sub_01069E).l
