; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00DDCA: 00DDCA-00DDDA (confirmed: executed in the CDL runs)

sub_00DDCA:
		jsr     sub_0096EC(pc)
		beq.s   loc_00DDD8
		lea     data_00DDDA(pc),a1
		jmp     loc_00933C(pc)
loc_00DDD8:
		rts
