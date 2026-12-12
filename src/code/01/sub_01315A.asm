; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01315A: 01315A-013188 (traced: reached by the static sweep)

sub_01315A:
		ori.b   #$04,$0001(a0)
		jsr     sub_01406E(pc)
		jsr     sub_01401E(pc)
		move.l  #$00080000,$0020(a0)
		movea.w $005C(a0),a1
		jsr     sub_013FFC(pc)
		tst.w   d1
		bne.s   loc_013180
		neg.l   $0020(a0)
loc_013180:
		move.b  #$01,$005B(a0)
		rts
