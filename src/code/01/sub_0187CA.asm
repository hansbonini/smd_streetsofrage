; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0187CA: 0187CA-0187FE (traced: reached by the static sweep)

sub_0187CA:
		lea     ($FC40).w,a6
		moveq.l #$01,d0
loc_0187D0:
		tst.l   -$0004(a6)
		beq.s   loc_0187F8
		move.b  d0,($FA50).w
		moveq.l #$0D,d7
		jsr     sub_010DA6(pc)
		jsr     sub_01881C(pc)
		moveq.l #$00,d0
		move.b  ($FF18).w,d0
		add.w   d0,d0
		lea     jtbl_0187FE(pc),a1
		move.w  -$02(a1,d0.w),d0
		adda.l  d0,a1
		jmp     (a1)
loc_0187F8:
		addq.w  #$0002,($FB4C).w
		rts
