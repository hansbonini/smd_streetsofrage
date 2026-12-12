; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00982C: 00982C-009842 (confirmed: executed in the CDL runs)

sub_00982C:
		tst.w   ($FFC6).w
		bne.s   loc_00983C
		cmpi.w  #$0300,d6
		bcs.s   loc_00983C
		subi.w  #$0100,d6
loc_00983C:
		bsr.s   sub_009842
		jmp     loc_009896(pc)
