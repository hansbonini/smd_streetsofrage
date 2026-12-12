; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009DC0: 009DC0-009E26 (confirmed: executed in the CDL runs)

sub_009DC0:
		addq.b  #$01,($FA70).w
		lea     (data_000A4E).l,a1
		moveq.l #$00,d0
		move.b  $0000(a0),d0
		subi.b  #$20,d0
		move.b  $00(a1,d0.w),d1
		lea     ($FA60).w,a1
		moveq.l #$02,d7
		tst.w   ($FF02).w
		bne.s   loc_009DEA
		lea     ($FA61).w,a1
		moveq.l #$01,d7
loc_009DEA:
		cmp.b   (a1)+,d1
		beq.s   loc_009DF2
		dbf     d7,loc_009DEA
loc_009DF2:
		subq.b  #$01,$0004(a1)
		lea     (data_000A5A).l,a1
		move.b  $00(a1,d0.w),d1
		add.b   $0049(a0),d1
		lea     ($FA6A).w,a1
		bclr.l  #$07,d1
		bne.s   loc_009E18
		cmp.b   (a1)+,d1
		beq.s   loc_009E20
		cmp.b   (a1)+,d1
		beq.s   loc_009E20
		rts
loc_009E18:
		cmp.b   $0002(a1),d1
		bne.s   loc_009E18
		addq.w  #$0003,a1
loc_009E20:
		subq.b  #$01,$0002(a1)
		rts
