; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012B3C: 012B3C-012B64 (confirmed: executed in the CDL runs)

sub_012B3C:
		moveq.l #$00,d0
		move.b  $0030(a0),d0
		add.w   d0,d0
		move.w  $00(a1,d0.w),d0
		jmp     $00(a1,d0.w)
loc_012B4C:
		moveq.l #$00,d0
		move.b  $005B(a0),d0
		add.w   d0,d0
		move.w  $00(a1,d0.w),d0
		jmp     $00(a1,d0.w)
loc_012B5C:
		lea     jtbl_012B64(pc),a1
		jmp     sub_012B3C(pc)
