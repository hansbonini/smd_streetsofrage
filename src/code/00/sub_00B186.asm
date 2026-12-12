; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B186: 00B186-00B196 (confirmed: executed in the CDL runs)

sub_00B186:
		moveq.l #$00,d0
		move.b  $0030(a0),d0
		add.w   d0,d0
		move.w  $00(a1,d0.w),d0
		movea.l d0,a1
		jmp     (a1)
