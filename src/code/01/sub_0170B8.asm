; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0170B8: 0170B8-0170E4 (traced: reached by the static sweep)

sub_0170B8:
		subq.b  #$01,$0078(a0)
		bne.s   loc_017084
		bclr.b  #$00,$006A(a0)
		bne.w   loc_01700E
loc_0170C8:
		jsr     sub_017B42(pc)
		moveq.l #$01,d1
		swap    d1
		tst.b   $0061(a0)
		beq.s   loc_0170D8
		neg.l   d1
loc_0170D8:
		move.b  #$05,$0067(a0)
		move.l  d1,$0020(a0)
		rts
