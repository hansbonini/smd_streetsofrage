; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00399A: 00399A-0039C6 (confirmed: executed in the CDL runs)

sub_00399A:
		move.b  $0054(a0),d2
		andi.b  #$0C,d2
		beq.s   loc_0039B6
		btst.l  #$02,d2
		beq.s   loc_0039B8
		bset.b  #$00,$0030(a0)
		bset.b  #$01,$0009(a0)
loc_0039B6:
		rts
loc_0039B8:
		bclr.b  #$00,$0030(a0)
		bclr.b  #$01,$0009(a0)
		rts
