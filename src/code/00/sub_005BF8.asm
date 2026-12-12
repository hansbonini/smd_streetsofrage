; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005BF8: 005BF8-005C0E (confirmed: executed in the CDL runs)

sub_005BF8:
		cmpi.w  #$0006,($FF02).w
		beq.s   loc_005C06
		addq.w  #$0004,($E000).w
		bra.s   loc_005C0A
loc_005C06:
		addq.w  #$0001,($E100).w
loc_005C0A:
		jmp     sub_00B17E(pc)
