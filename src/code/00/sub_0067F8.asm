; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0067F8: 0067F8-006810 (confirmed: executed in the CDL runs)

sub_0067F8:
		moveq.l #$CF,d7
		jsr     sub_005976(pc)
		move.b  #$0C,$000D(a0)
		bclr.b  #$00,$0001(a0)
		addq.b  #$01,$0030(a0)
		rts
