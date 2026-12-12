; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07380C: 07380C-073832 (confirmed: executed in the CDL runs)

sub_07380C:
		moveq.l #$00,d1
		move.b  (a4)+,d0
		move.b  (a4),d1
		lsl.w   #$08,d0
		or.w    d1,d0
		ext.l   d0
		adda.l  d0,a4
		btst.b  #$07,$0001(a3)
		bne.s   loc_07382A
		bclr.b  #$03,(a3)
		bclr.b  #$05,(a3)
loc_07382A:
		move.b  #$C0,$0014(a3)
		rts
