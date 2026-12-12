; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C114: 00C114-00C126 (traced: reached by the static sweep)

sub_00C114:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00C11E
		jmp     sub_012B02(pc)
loc_00C11E:
		lea     jtbl_00C126(pc),a1
		jmp     sub_012B3C(pc)
