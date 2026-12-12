; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BEBA: 00BEBA-00BECC (traced: reached by the static sweep)

sub_00BEBA:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00BEC4
		jmp     sub_012B02(pc)
loc_00BEC4:
		lea     jtbl_00BECC(pc),a1
		jmp     sub_012B3C(pc)
