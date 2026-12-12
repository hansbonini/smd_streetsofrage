; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000576: 000576-00059C (confirmed: executed in the CDL runs)

sub_000576:
		move.w  ($FF02).w,d0
		add.w   d0,d0
		move.w  d0,d1
		add.w   d0,d0
		add.w   d1,d0
		lea     (data_01C378).l,a1
		lea     $00(a1,d0.w),a3
		movea.l (a3)+,a6
		jsr     (sub_01053E).l
		move.b  #$0F,($FA6A).w
		rts
