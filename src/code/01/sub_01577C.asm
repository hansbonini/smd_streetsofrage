; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01577C: 01577C-01579C (traced: reached by the static sweep)

sub_01577C:
		jsr     sub_01573C(pc)
		move.l  #$00060000,$0020(a0)
		move.l  #$00060000,$001C(a0)
		jmp     sub_01566E(pc)
loc_015794:
		lea     jtbl_01579C(pc),a1
		jmp     sub_012B3C(pc)
