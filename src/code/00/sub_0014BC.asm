; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0014BC: 0014BC-0014CA (confirmed: executed in the CDL runs)

sub_0014BC:
		addq.w  #$0002,($FB0E).w
		moveq.l #$0A,d0
		jsr     (sub_00A8B8).l
		rts
