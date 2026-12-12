; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01A01E: 01A01E-01A0B4 (confirmed: executed in the CDL runs)

sub_01A01E:
		jsr     sub_019DA6(pc)
		jsr     sub_01A0B4(pc)
		jsr     sub_0181BC(pc)
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.l  #$93409401,(a6)
		move.w  #$9500,(a6)
		move.w  #$96ED,(a6)
		move.w  #$977F,(a6)
		move.l  #$70000083,($FC00).w
		move.w  ($FC00).w,(a6)
		move.w  ($FC02).w,(a6)
		move.w  #$0000,($00A11100).l
		jsr     (sub_010F80).l
		jsr     (sub_0114DA).l
loc_01A06E:
		tst.w   ($FB06).w
		beq.s   loc_01A078
		subq.w  #$0001,($FB06).w
loc_01A078:
		addq.w  #$0001,($FB08).w
loc_01A07C:
		jsr     (sub_00810C).l
		jsr     (sub_008510).l
loc_01A088:
		btst.b  #$06,($FF44).w
		beq.s   loc_01A0A8
		lea     ($FA19).w,a1
		moveq.l #$00,d6
		moveq.l #$05,d7
		jsr     (sub_010690).l
		tst.b   d0
		bne.s   loc_01A0A8
		jsr     (sub_072914).l
loc_01A0A8:
		jsr     (sub_072914).l
		movem.l (a7)+,d0-d7/a0-a6
		rte
