; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0732EA: 0732EA-073302 (confirmed: executed in the CDL runs)

sub_0732EA:
		subi.b  #$F0,d5
		andi.w  #$00FF,d5
		lsl.w   #$02,d5
		tst.b   $0001(a3)
		bmi.s   loc_0732FE
		jmp     sub_073302(pc,d5.w)
loc_0732FE:
		jmp     sub_073342(pc,d5.w)
