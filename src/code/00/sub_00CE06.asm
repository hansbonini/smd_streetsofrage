; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CE06: 00CE06-00CE30 (confirmed: executed in the CDL runs)

sub_00CE06:
		tst.b   $0058(a0)
		beq.s   loc_00CE2E
		move.w  #$FFA1,d7
		jsr     sub_01069E(pc)
		move.b  #$00,$0058(a0)
		move.w  #$000A,$0054(a0)
		move.b  #$03,$0030(a0)
		movea.w #$F416,a1
		jmp     sub_00CFA4(pc)
loc_00CE2E:
		rts
