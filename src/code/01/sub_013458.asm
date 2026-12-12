; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013458: 013458-013484 (traced: reached by the static sweep)

sub_013458:
		movea.w $005C(a0),a1
		tst.b   $000A(a1)
		bne.s   loc_013464
		rts
loc_013464:
		move.b  $000A(a1),$005A(a0)
		move.w  #$23B6,$000E(a0)
		addq.b  #$01,$000A(a0)
		move.b  #$01,$005B(a0)
		moveq.l #$01,d0
		move.w  $0058(a0),d7
		jsr     sub_015220(pc)
