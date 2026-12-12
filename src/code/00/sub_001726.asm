; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001726: 001726-001738 (confirmed: executed in the CDL runs)

sub_001726:
		moveq.l #$8A,d7
		jsr     (sub_01069E).l
		addq.w  #$0002,($F904).w
		jmp     (sub_00AD8E).l
