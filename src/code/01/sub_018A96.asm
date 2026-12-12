; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018A96: 018A96-018AB4 (traced: reached by the static sweep)

sub_018A96:
		lea     ($00C00000).l,a1
		move.w  #$07DB,d6
		moveq.l #$00,d0
		move.b  ($FF18).w,d0
		add.w   d0,d0
		lea     jtbl_018AB4(pc),a2
		move.w  $00(a2,d0.w),d0
		adda.l  d0,a2
		jmp     (a2)
