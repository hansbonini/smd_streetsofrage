; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012E82: 012E82-012E98 (traced: reached by the static sweep)

sub_012E82:
		move.w  #$2130,d1
		moveq.l #$2A,d0
		jsr     sub_0140CE(pc)
		ori.b   #$04,$0001(a0)
		addq.b  #$01,$0030(a0)
		rts
