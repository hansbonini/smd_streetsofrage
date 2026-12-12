; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07302E: 07302E-073066 (confirmed: executed in the CDL runs)

sub_07302E:
		tst.b   ($00FFF002).l
		bne.w   sub_073066
		move.b  #$10,($00FFF002).l
		move.b  #$04,($00FFF003).l
		moveq.l #$00,d0
		move.b  d0,($00FFF130).l
		move.b  d0,($00FFF160).l
		move.b  d0,($00FFF190).l
		move.b  d0,($00FFF1C0).l
		bra.w   sub_0731A2
