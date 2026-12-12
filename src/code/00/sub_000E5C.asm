; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000E5C: 000E5C-000F46 (confirmed: executed in the CDL runs)

sub_000E5C:
		lea     ($00FF6800).l,a4
		lea     (ArtStageTable).l,a0
		move.w  ($FF02).w,d0
		add.w   d0,d0
		adda.w  $00(a0,d0.w),a0
		moveq.l #$00,d0
		jsr     sub_0081A4(pc)
		move.w  #$0001,($FB5A).w
		tst.b   ($FA32).w
		bne.s   loc_000E8A
		move.w  ($FFC6).w,($FB5A).w
loc_000E8A:
		cmpi.b  #$03,($FF38).w
		beq.s   loc_000E98
		move.b  ($FF18).w,($FF38).w
loc_000E98:
		lea     (PaletteCueTable).l,a1
		move.w  ($FF02).w,d0
		add.w   d0,d0
		adda.w  $00(a1,d0.w),a1
		move.w  ($FF04).w,d0
		add.w   d0,d0
		adda.w  $00(a1,d0.w),a1
		move.l  (a1)+,($FC14).w
		move.w  (a1)+,d0
		lea     (data_01C1BC).l,a2
		move.w  $00(a2,d0.w),($FB20).w
		move.w  $02(a2,d0.w),($FB12).w
		lea     (sub_010538).l,a5
		jsr     sub_000F46(pc)
		jsr     sub_000CC0(pc)
		move.w  ($FB20).w,d2
		add.b   d2,($FB12).w
		jsr     sub_000CC0(pc)
		add.b   d2,($FB12).w
		jsr     sub_000CC0(pc)
		add.b   d2,($FB12).w
		cmpi.w  #$0002,($FF02).w
		bne.s   loc_000F18
		jsr     sub_000E46(pc)
		move.b  #$4E,$0000(a1)
		move.w  #$0288,$0010(a1)
		jsr     sub_000E46(pc)
		move.b  #$4E,$0000(a1)
		move.w  #$02B8,$0010(a1)
loc_000F18:
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_000F36
		moveq.l #$03,d7
		moveq.l #$53,d0
		lea     ($B900).w,a1
loc_000F28:
		move.b  d0,$0000(a1)
		subq.b  #$01,d0
		lea     $0080(a1),a1
		dbf     d7,loc_000F28
loc_000F36:
		move.w  #$0012,($FB14).w
		bset.b  #$02,($FB14).w
		jmp     sub_000D70(pc)
