; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B748: 00B748-00B768 (confirmed: executed in the CDL runs)

sub_00B748:
		movem.l d0/d7/a0,-(a7)
		lea     (KosLoadTable).l,a0
		lsl.w   #$03,d7
		movea.l $04(a0,d7.w),a1
		movea.l $00(a0,d7.w),a0
		jsr     (sub_0085A2).l
		movem.l (a7)+,d0/d7/a0
		rts
