; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004D40: 004D40-004D60 (confirmed: executed in the CDL runs)

sub_004D40:
		tst.w   ($FA1A).w
		bne.s   loc_004D5E
		tst.b   ($FA44).w
		bne.s   loc_004D5E
		move.b  #$01,($FA44).w
		move.b  #$08,($FA45).w
		moveq.l #$a3,d7
		jmp     sub_0035D6(pc)
loc_004D5E:
		rts
