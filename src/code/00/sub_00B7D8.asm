; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B7D8: 00B7D8-00B7F8 (confirmed: executed in the CDL runs)

sub_00B7D8:
		move.b  #$01,($FA01).w
		lea     ($F400).w,a1
		lsl.w   #$05,d0
		adda.w  d0,a1
		moveq.l #$00,d1
		jsr     (sub_010400).l
		adda.w  #$0060,a1
		jmp     (sub_010400).l
