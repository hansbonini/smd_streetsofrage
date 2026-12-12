; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CBFE: 00CBFE-00CC1E (confirmed: executed in the CDL runs)

sub_00CBFE:
		ori.b   #$01,$0001(a0)
		move.w  #$D212,$0050(a0)
		move.w  #$D312,$0052(a0)
		move.w  #$0001,$0054(a0)
		move.b  #$01,$0030(a0)
		rts
