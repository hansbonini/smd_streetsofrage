; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019BD8: 019BD8-019C04 (confirmed: executed in the CDL runs)

sub_019BD8:
		lea     data_019C04(pc),a1
		move.w  ($FF02).w,d0
		add.w   d0,d0
		adda.w  $00(a1,d0.w),a1
		move.w  (a1),d1
		lea     $00(a1,d1.w),a2
		move.l  a2,($FC34).w
		move.w  $0002(a1),d1
		lea     $00(a1,d1.w),a2
		move.l  a2,($FC38).w
		move.w  jtbl_019C4C(pc,d0.w),d0
		jmp     jtbl_019C4C(pc,d0.w)
