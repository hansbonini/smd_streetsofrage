; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007DAA: 007DAA-007DC4 (confirmed: executed in the CDL runs)

sub_007DAA:
		tst.b   ($FA15).w
		beq.s   loc_007DC2
		addq.b  #$01,$0030(a0)
		move.l  #$00085E00,$0024(a0)
		moveq.l #$C8,d7
		jmp     sub_006ACA(pc)
loc_007DC2:
		rts
