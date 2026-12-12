; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014324: 014324-01434C (traced: reached by the static sweep)

sub_014324:
		ori.b   #$09,$0001(a0)
		movea.w $0050(a0),a1
		move.b  $0040(a1),$0040(a0)
loc_014334:
		move.l  #$00300001,d0
		jsr     sub_012B0A(pc)
		tst.b   $0041(a1)
		bne.s   loc_014334
		move.w  a1,$0052(a0)
		addq.b  #$01,$0030(a0)
