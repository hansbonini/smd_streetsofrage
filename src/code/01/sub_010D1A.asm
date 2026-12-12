; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010D1A: 010D1A-010D2A (confirmed: executed in the CDL runs)

sub_010D1A:
		lea     ($B880).w,a1
loc_010D1E:
		cmpi.b  #$01,$0000(a1)
		bne.s   sub_010D2A
		moveq.l #$00,d7
loc_010D28:
		rts
