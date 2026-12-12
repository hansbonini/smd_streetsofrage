; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006ABC: 006ABC-006ACA (confirmed: executed in the CDL runs)

sub_006ABC:
		ori.b   #$40,$0001(a0)
loc_006AC2:
		moveq.l #$00,d1
loc_006AC4:
		jmp     (sub_00B1D6).l
