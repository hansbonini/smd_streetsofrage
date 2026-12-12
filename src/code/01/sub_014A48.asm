; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014A48: 014A48-014A7C (traced: reached by the static sweep)

sub_014A48:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_014A7A
		movea.w $005C(a0),a1
		moveq.l #$00,d0
		move.b  $0034(a1),d0
		sub.w   d0,$0032(a0)
		cmpi.b  #$03,$007C(a1)
		bne.s   loc_014A6A
		bset.b  #$01,$0037(a0)
loc_014A6A:
		jsr     sub_015604(pc)
		move.b  #$00,$005B(a0)
		move.b  #$06,$0030(a0)
loc_014A7A:
		rts
