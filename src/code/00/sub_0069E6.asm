; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0069E6: 0069E6-0069F8 (confirmed: executed in the CDL runs)

sub_0069E6:
		moveq.l #$00,d0
		move.b  $0050(a0),d0
		movea.l a1,a0
		add.w   d0,d0
		move.w  jtbl_0069F8(pc,d0.w),d0
		jmp     jtbl_0069F8(pc,d0.w)
