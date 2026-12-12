; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000FE8: 000FE8-001060 (confirmed: executed in the CDL runs)

sub_000FE8:
		clr.b   ($FA7B).w
		move.w  #$0001,($FF06).w
		move.w  #$0003,($E000).w
		moveq.l #$02,d0
		jsr     (sub_00A63A).l
		clr.w   ($FB0E).w
		moveq.l #$00,d1
		lea     ($B800).w,a1
		jsr     (sub_0103D0).l
		moveq.l #$02,d4
		moveq.l #$00,d5
		lea     data_001060(pc),a6
		lea     data_00108A(pc),a5
loc_00101C:
		moveq.l #$09,d6
		move.l  (a6)+,d7
		jsr     (sub_01290A).l
		move.w  (a5)+,d5
		dbf     d4,loc_00101C
		move.w  #$0040,($FB0C).w
		lea     (Palette_07267C).l,a6
		tst.b   ($FC0A).w
		beq.s   loc_001044
		lea     (Palette_072684).l,a6
loc_001044:
		jsr     (sub_010538).l
		tst.b   ($FC0A).w
		bne.s   loc_001058
loc_001050:
		move.b  #$03,($FA09).w
		rts
loc_001058:
		move.b  #$01,($FA09).w
		rts
