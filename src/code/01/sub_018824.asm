; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018824: 018824-018840 (traced: reached by the static sweep)

sub_018824:
		moveq.l #$00,d0
		move.b  ($FA50).w,d0
		bne.s   loc_01882E
		rts
loc_01882E:
		clr.b   ($FA50).w
		lea     jtbl_018840(pc),a1
		add.w   d0,d0
		move.w  -$02(a1,d0.w),d0
		adda.l  d0,a1
		jmp     (a1)
