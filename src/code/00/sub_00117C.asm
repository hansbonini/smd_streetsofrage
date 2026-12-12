; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00117C: 00117C-0011C8 (confirmed: executed in the CDL runs)

sub_00117C:
		jsr     sub_007F00(pc)
		clr.l   ($DA00).w
		move.l  #$0D0C0504,d0
		jsr     (sub_00A8B8).l
		moveq.l #$10,d0
		jsr     (sub_00A8B8).l
		jsr     sub_0011D4(pc)
		move.w  #$2000,d4
		jsr     sub_0012E4(pc)
		jsr     sub_001370(pc)
		tst.b   ($FA7B).w
		beq.s   loc_0011C2
		jsr     sub_0013E6(pc)
		jsr     sub_00145A(pc)
		move.l  #$00000F0E,d0
		jsr     (sub_00A8B8).l
loc_0011C2:
		addq.w  #$0002,($FB0E).w
		rts
