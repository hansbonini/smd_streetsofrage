; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01513C: 01513C-015168 (traced: reached by the static sweep)

sub_01513C:
		movea.w $005C(a0),a1
		tst.b   $000A(a1)
		bne.s   loc_015148
		rts
loc_015148:
		move.b  $000A(a1),$005A(a0)
		move.w  #$2343,$000E(a0)
		addq.b  #$01,$000A(a0)
		move.b  #$01,$005B(a0)
		moveq.l #$01,d0
		move.w  $0058(a0),d7
		jsr     sub_015220(pc)
