; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BBE2: 00BBE2-00BBEE (traced: reached by the static sweep)

sub_00BBE2:
		moveq.l #$03,d0
		moveq.l #$01,d4
		move.w  #$DFFF,d5
		jmp     loc_00B838(pc)
