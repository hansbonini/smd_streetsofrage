; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012832: 012832-012842 (confirmed: executed in the CDL runs)

sub_012832:
		moveq.l #$00,d0
		lea     Eni_012842(pc),a0
		lea     ($FF4A).w,a1
		jmp     (sub_0082D6).l
