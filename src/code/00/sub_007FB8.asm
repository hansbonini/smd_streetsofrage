; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007FB8: 007FB8-008046 (confirmed: executed in the CDL runs)

sub_007FB8:
		bsr.s   sub_007F6C
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.w  #$8F01,(a6)
		move.l  #$93FF94FF,(a6)
		move.w  #$9780,(a6)
		move.l  #$40000080,(a6)
		move.w  #$0000,($00C00000).l
loc_007FE4:
		move.w  (a6),d7
		andi.w  #$0002,d7
		bne.s   loc_007FE4
		move.w  #$8F02,(a6)
		move.w  #$0000,($00A11100).l
		clr.l   ($DA00).w
		bsr.s   sub_00804C
		bsr.s   sub_00805A
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.l  #$93409400,(a6)
		move.w  #$9500,(a6)
		move.w  #$96FA,(a6)
		move.w  #$977F,(a6)
		move.l  #$C0000080,(a6)
		move.w  #$0000,($00A11100).l
		move.l  #$40000010,($00C00004).l
		lea     ($00C00000).l,a1
		moveq.l #$00,d1
		jmp     (loc_010432).l
