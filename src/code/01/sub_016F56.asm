; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016F56: 016F56-016F68 (traced: reached by the static sweep)

sub_016F56:
		subq.b  #$01,$005C(a0)
		bne.s   loc_016F64
		clr.b   $0067(a0)
		clr.l   $001C(a0)
loc_016F64:
		jmp     sub_017AB8(pc)
