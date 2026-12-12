; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C16E: 00C16E-00C17C (traced: reached by the static sweep)

sub_00C16E:
		moveq.l #$00,d0
		move.b  $0058(a0),d0
		moveq.l #$FF,d4
		moveq.l #$00,d5
		jmp     loc_00B838(pc)
