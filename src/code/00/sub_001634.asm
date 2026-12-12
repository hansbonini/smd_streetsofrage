; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001634: 001634-001706 (confirmed: executed in the CDL runs)

sub_001634:
		lea     ($00FF0000).l,a1
		move.w  #$01F9,d7
		moveq.l #$00,d1
loc_001640:
		jsr     (sub_0103D0).l
		dbf     d7,loc_001640
		move.w  #$012C,($F900).w
		move.w  #$0001,($FF06).w
		move.w  #$0040,($FB0C).w
		lea     (Palette_071F30).l,a6
		jsr     (sub_010538).l
		move.b  #$06,($B800).w
		move.w  #$0000,($B858).w
		move.w  #$0020,($B810).w
		lea     data_001708(pc),a6
		cmpi.b  #$03,($FF18).w
		bne.s   loc_00169C
		move.b  #$06,($B880).w
		move.w  #$0002,($B8D8).w
		move.w  #$00E0,($B890).w
		lea     data_001706(pc),a6
loc_00169C:
		jsr     (sub_010538).l
		move.b  #$07,($B900).w
		move.b  #$01,($B950).w
		move.b  #$07,($B980).w
		move.b  #$00,($B9D0).w
		move.b  #$07,($BA00).w
		move.b  #$02,($BA50).w
		move.l  #$00352003,d0
		jsr     (sub_00A63A).l
		lea     (Kos_071C6C).l,a0
		lea     ($00FF8000).l,a1
		jsr     (sub_0085A2).l
		moveq.l #$04,d0
		jsr     (sub_00A5F4).l
		move.l  #$14131211,d0
		jsr     (sub_00A8B8).l
		move.l  #$00001615,d0
		jsr     (sub_00A8B8).l
		rts
