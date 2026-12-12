; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00212C: 00212C-002140 (confirmed: executed in the CDL runs)

sub_00212C:
		subq.b  #$01,$000D(a0)
		bne.s   loc_00213E
		tst.b   $0060(a0)
		bne.w   sub_002D20
		jmp     loc_002CD2(pc)
loc_00213E:
		rts
