; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018A02: 018A02-018A1E (traced: reached by the static sweep)

sub_018A02:
		moveq.l #$00,d0
		move.b  ($FA4F).w,d0
		bne.s   loc_018A0C
		rts
loc_018A0C:
		clr.b   ($FA4F).w
		lea     jtbl_018A1E(pc),a1
		add.w   d0,d0
		move.w  -$02(a1,d0.w),d0
		adda.l  d0,a1
		jmp     (a1)
