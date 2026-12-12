; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BF00: 00BF00-00BF12 (traced: reached by the static sweep)

sub_00BF00:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00BF0A
		jmp     sub_012B02(pc)
loc_00BF0A:
		lea     jtbl_00BF12(pc),a1
		jmp     sub_012B3C(pc)
