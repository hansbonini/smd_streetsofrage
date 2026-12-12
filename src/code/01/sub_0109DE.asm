; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0109DE: 0109DE-0109EA (traced: reached by the static sweep)

sub_0109DE:
		lea     ($B800).w,a0
		moveq.l #$B0,d7
		jmp     (sub_004E6C).l
