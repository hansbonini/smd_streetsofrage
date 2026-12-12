; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BC5C: 00BC5C-00BC6E (traced: reached by the static sweep)

sub_00BC5C:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00BC66
		jmp     sub_012B02(pc)
loc_00BC66:
		lea     jtbl_00BC6E(pc),a1
		jmp     sub_012B3C(pc)
