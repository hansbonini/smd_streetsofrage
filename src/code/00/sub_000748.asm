; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000748: 000748-000784 (confirmed: executed in the CDL runs)

sub_000748:
		bset.b  #$00,($FB14).w
		bne.s   loc_000756
		move.w  #$0010,($FB16).w
loc_000756:
		btst.b  #$01,($FB14).w
		bne.s   loc_000770
		subq.w  #$0001,($FB16).w
		bne.s   loc_000782
		bset.b  #$01,($FB14).w
		move.b  #$00,($FA27).w
loc_000770:
		tst.b   ($FA27).w
		beq.s   loc_000782
		bclr.b  #$01,($FA05).w
		move.w  #$0004,($FB14).w
loc_000782:
		rts
