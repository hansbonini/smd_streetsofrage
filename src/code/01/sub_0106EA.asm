; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0106EA: 0106EA-01077C (confirmed: executed in the CDL runs)

sub_0106EA:
		move.w  ($FF48).w,($00C00004).l
		move.w  #$2500,sr
		jsr     (sub_007FB8).l
		lea     ($00FF0000).l,a1
		move.w  #$01F9,d7
		moveq.l #$00,d1
loc_010708:
		jsr     sub_0103D0(pc)
		dbf     d7,loc_010708
		clr.w   ($FF06).w
		clr.w   ($FF04).w
		move.w  #$005A,($FB58).w
		move.b  #$01,($FA1F).w
		move.w  #$0040,($FB0C).w
		move.b  #$01,($FA04).w
		jsr     (sub_0195F6).l
		jsr     sub_01061C(pc)
		jsr     sub_0119AC(pc)
		jsr     (sub_019848).l
		jsr     sub_0110AC(pc)
		jsr     sub_01119E(pc)
		jsr     sub_010E42(pc)
		jsr     sub_011564(pc)
		jsr     (sub_000E5C).l
		jsr     sub_0112C0(pc)
		jsr     sub_010526(pc)
		move.w  ($FF46).w,($00C00004).l
		move.w  #$2700,sr
		addq.w  #$0002,($FF00).w
		jsr     sub_0107F2(pc)
		jsr     sub_00AD8E(pc)
		bra.s   loc_010780
