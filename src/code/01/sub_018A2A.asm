; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018A2A: 018A2A-018A50 (traced: reached by the static sweep)

sub_018A2A:
		lea     data_018A6A(pc),a4
		moveq.l #$02,d6
		bsr.s   sub_018A52
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_018A68
		bsr.s   sub_018A50
		lea     jtbl_018A82(pc),a4
		moveq.l #$00,d0
		move.b  ($FF18).w,d0
		add.w   d0,d0
		move.w  -$02(a4,d0.w),d0
		adda.l  d0,a4
		jmp     (a4)
