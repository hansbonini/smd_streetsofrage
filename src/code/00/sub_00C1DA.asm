; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C1DA: 00C1DA-00C218 (traced: reached by the static sweep)

sub_00C1DA:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00C216
		jsr     sub_00C318(pc)
		moveq.l #$01,d0
		jsr     sub_00B736(pc)
		move.l  a6,$005E(a1)
		move.b  #$01,$0058(a1)
		moveq.l #$00,d7
		jsr     sub_00C31E(pc)
		moveq.l #$02,d0
		jsr     sub_00B736(pc)
		move.l  a6,$005E(a1)
		move.b  #$02,$0058(a1)
		move.w  #$0198,$0054(a0)
		move.b  #$03,$0030(a0)
loc_00C216:
		rts
