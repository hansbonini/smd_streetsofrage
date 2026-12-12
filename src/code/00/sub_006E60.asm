; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006E60: 006E60-006E7E (confirmed: executed in the CDL runs)

sub_006E60:
		move.w  #$0004,$0024(a0)
		move.w  #$FFF6,$001C(a0)
		move.w  #$0002,$0020(a0)
		ori.b   #$04,$0001(a0)
		addq.b  #$01,$0030(a0)
		rts
