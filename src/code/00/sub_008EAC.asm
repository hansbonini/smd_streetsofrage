; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008EAC: 008EAC-008F44 (confirmed: executed in the CDL runs)

sub_008EAC:
		move.w  ($FF48).w,($00C00004).l
		move.w  #$2500,sr
		jsr     sub_007FB8(pc)
		moveq.l #$00,d1
		move.w  #$01FA,d7
		lea     ($00FF0000).l,a1
loc_008EC8:
		jsr     sub_0103D0(pc)
		dbf     d7,loc_008EC8
		clr.w   ($FF06).w
		lea     (data_07228A).l,a6
		jsr     sub_01053E(pc)
		move.l  #$00000301,d0
		jsr     sub_00A63A(pc)
		moveq.l #$01,d0
		jsr     sub_00A82A(pc)
		moveq.l #$01,d0
		jsr     sub_00A5F4(pc)
		btst.b  #$07,($FF44).w
		beq.s   loc_008F16
		move.l  #$45B40003,($00C00004).l
		move.l  #$27D427CD,($00C00000).l
		move.w  #$0EEE,($F422).w
loc_008F16:
		move.w  #$0028,($FB02).w
		move.w  #$0040,($FB0C).w
		clr.w   ($FB00).w
		clr.w   ($FB0A).w
		jsr     sub_01061C(pc)
		jsr     sub_010526(pc)
		move.w  ($FF46).w,($00C00004).l
		move.w  #$2700,sr
		addq.w  #$0002,($FF00).w
		rts
