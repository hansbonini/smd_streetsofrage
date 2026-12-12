; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C160: 00C160-00C16E (traced: reached by the static sweep)

sub_00C160:
		moveq.l #$00,d0
		move.b  $0058(a0),d0
		moveq.l #$01,d4
		moveq.l #$00,d5
		jmp     loc_00B838(pc)
