; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010CF4: 010CF4-010D08 (confirmed: executed in the CDL runs)

sub_010CF4:
		lea     jtbl_010D08(pc),a1
		moveq.l #$00,d0
		move.b  ($FF18).w,d0
		add.w   d0,d0
		move.w  $00(a1,d0.w),d0
		adda.l  d0,a1
		jmp     (a1)
