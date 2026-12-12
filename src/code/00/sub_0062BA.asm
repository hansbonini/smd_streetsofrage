; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0062BA: 0062BA-0062DA (traced: reached by the static sweep)

sub_0062BA:
		jsr     sub_0097E6(pc)
		beq.w   sub_005D7C
		jsr     sub_00AA22(pc)
		bne.s   loc_0062D6
		tst.b   $007C(a0)
		bne.s   loc_0062D6
		jsr     sub_00AD2A(pc)
		beq.w   sub_00B20E
loc_0062D6:
		jmp     loc_006328(pc)
