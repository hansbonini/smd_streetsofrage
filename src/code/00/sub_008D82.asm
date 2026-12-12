; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008D82: 008D82-008DD4 (traced: reached by the static sweep)

sub_008D82:
		subq.b  #$01,($F91C).w
		bne.s   loc_008DC6
		addq.w  #$0002,($F91E).w
		move.w  ($F91E).w,d3
		cmpi.w  #$000C,d3
		bcc.s   loc_008DC8
		move.b  ($F91D).w,($F91C).w
		lea     (data_01F716).l,a1
		move.w  -$02(a1,d3.w),d1
		lea     $00(a1,d1.w),a6
		jsr     sub_01053E(pc)
		move.w  ($F90C).w,d1
		addq.w  #$0001,d1
		muls.w  #$000A,d1
		add.w   d1,d3
		move.w  -$02(a1,d3.w),d1
		lea     $00(a1,d1.w),a6
		jmp     sub_01053E(pc)
loc_008DC6:
		rts
loc_008DC8:
		addq.w  #$0002,($F910).w
		move.w  #$0EEE,($F402).w
		rts
