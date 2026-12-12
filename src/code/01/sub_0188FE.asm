; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0188FE: 0188FE-018934 (traced: reached by the static sweep)

sub_0188FE:
		move.b  ($FC04).w,d0
		or.b    ($FC08).w,d0
loc_018906:
		btst.l  #$07,d0
		beq.s   loc_0188EA
		lea     ($FB00).w,a6
		jsr     sub_010CCC(pc)
		move.b  #$02,($FA4F).w
		move.w  #$0052,($FB4C).w
		moveq.l #$00,d0
		move.b  ($FF18).w,d0
		add.w   d0,d0
		lea     jtbl_018934(pc),a1
		move.w  -$02(a1,d0.w),d0
		adda.l  d0,a1
		jmp     (a1)
