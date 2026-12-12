; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0731BA: 0731BA-0731DE (confirmed: executed in the CDL runs)

sub_0731BA:
		btst.b  #$01,(a3)
		bne.s   loc_0731DC
		btst.b  #$05,(a3)
		bne.s   loc_0731DC
		btst.b  #$00,(a3)
		bne.s   loc_0731DC
		move.b  #$28,d0
		move.b  $0001(a3),d1
		ori.b   #$F0,d1
		jsr     sub_073286(pc)
loc_0731DC:
		rts
