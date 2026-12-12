; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0107F2: 0107F2-010840 (confirmed: executed in the CDL runs)

sub_0107F2:
		btst.b  #$00,($FF18).w
		beq.s   loc_010818
		move.b  ($FF1E).w,($B850).w
		move.b  #$01,($B800).w
		move.b  #$02,($FF21).w
		bset.b  #$02,($B859).w
		bset.b  #$03,($B84B).w
loc_010818:
		btst.b  #$01,($FF18).w
		beq.s   loc_01083E
		move.b  ($FF1F).w,($B8D0).w
		move.b  #$01,($B880).w
		move.b  #$02,($FF24).w
		bset.b  #$02,($B8D9).w
		bset.b  #$03,($B8CB).w
loc_01083E:
		rts
