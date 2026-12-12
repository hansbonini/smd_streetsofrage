; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01833C: 01833C-018350 (traced: reached by the static sweep)

sub_01833C:
		jsr     sub_0188BE(pc)
		lea     jtbl_018350(pc),a1
		move.w  ($FB4C).w,d0
		move.w  $00(a1,d0.w),d0
		adda.l  d0,a1
		jmp     (a1)
