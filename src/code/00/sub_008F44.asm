; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008F44: 008F44-008F52 (confirmed: executed in the CDL runs)

sub_008F44:
		moveq.l #$00,d0
		move.w  ($FB0A).w,d0
		move.w  StateJumps_008F52(pc,d0.w),d0
		movea.l d0,a1
		jmp     (a1)
