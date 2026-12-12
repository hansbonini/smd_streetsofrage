; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C192: 00C192-00C1BA (traced: reached by the static sweep)

sub_00C192:
		ori.b   #$01,$0001(a0)
		jsr     sub_00C318(pc)
		moveq.l #$00,d0
		jsr     sub_00B736(pc)
		move.l  a6,$005E(a1)
		move.b  #$01,$0058(a1)
		move.w  #$0198,$0054(a0)
		move.b  #$01,$0030(a0)
		rts
