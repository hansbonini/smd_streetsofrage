; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0005F4: 0005F4-0006A6 (confirmed: executed in the CDL runs)

sub_0005F4:
		move.b  #$00,($FA70).w
		cmpi.b  #$03,($FF38).w
		beq.s   loc_000608
		move.b  ($FF18).w,($FF38).w
loc_000608:
		lea     (PaletteCueTable).l,a1
		move.w  ($FF02).w,d0
		add.w   d0,d0
		adda.w  $00(a1,d0.w),a1
		move.w  ($FF04).w,d0
		addq.w  #$0001,d0
		add.w   d0,d0
		adda.w  $00(a1,d0.w),a1
		lea     (sub_01053E).l,a5
		jsr     sub_000F46(pc)
		cmpi.w  #$0004,($FF02).w
		bcs.s   loc_00067A
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_00066A
		cmpi.w  #$0005,($FF04).w
		bcs.s   loc_000682
loc_000646:
		cmpi.w  #$0006,($FF02).w
		beq.s   loc_000656
		move.w  #$000E,($FB14).w
		rts
loc_000656:
		move.b  #$01,($FA79).w
		move.b  #$01,($FA73).w
		move.w  #$000C,($FB14).w
		rts
loc_00066A:
		cmpi.w  #$0005,($FF04).w
		bcs.s   loc_000682
		bset.b  #$06,($FA05).w
		bra.s   loc_000682
loc_00067A:
		cmpi.w  #$0003,($FF04).w
		bcc.s   loc_000646
loc_000682:
		jsr     sub_000CC0(pc)
		move.w  ($FB20).w,d2
		add.b   d2,($FB12).w
		jsr     sub_000CC0(pc)
		add.b   d2,($FB12).w
		jsr     sub_000CC0(pc)
		add.b   d2,($FB12).w
		move.w  #$0012,($FB14).w
		rts
