; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0149CC: 0149CC-0149EC (traced: reached by the static sweep)

sub_0149CC:
		move.b  #$02,$005B(a0)
		moveq.l #$00,d0
		move.b  $0034(a1),d0
		jsr     sub_015632(pc)
		cmpi.b  #$06,$0030(a0)
		bne.s   loc_0149EA
		bset.b  #$01,$0037(a0)
loc_0149EA:
		rts
