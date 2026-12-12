; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019D16: 019D16-019D92 (confirmed: executed in the CDL runs)

sub_019D16:
		movem.l d0-d7/a0-a6,-(a7)
		move.b  ($FA00).w,d1
		beq.w   loc_01A088
		move.b  #$00,($FA00).w
		lea     ($00C00004).l,a0
		lea     ($00C00000).l,a1
		move.w  (a0),d0
		cmpi.b  #$02,d1
		beq.w   loc_01A07C
		move.l  #$40000010,($00C00004).l
		move.w  ($E00E).w,(a1)
		move.w  ($E10E).w,(a1)
		bclr.b  #$00,($FA01).w
		beq.s   loc_019D86
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.l  #$93409400,(a6)
		move.w  #$9500,(a6)
		move.w  #$96FA,(a6)
		move.w  #$977F,(a6)
		move.l  #$C0000080,(a6)
		move.w  #$0000,($00A11100).l
loc_019D86:
		move.w  ($FF06).w,d0
		add.w   d0,d0
		add.w   d0,d0
		jmp     sub_019D92(pc,d0.w)
