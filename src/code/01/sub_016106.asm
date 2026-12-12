; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016106: 016106-016118 (traced: reached by the static sweep)

sub_016106:
		subq.b  #$01,$005C(a0)
		bne.s   loc_016114
		clr.b   $0067(a0)
		clr.l   $001C(a0)
loc_016114:
		jmp     sub_017AB8(pc)
