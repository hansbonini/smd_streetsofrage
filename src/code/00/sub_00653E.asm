; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00653E: 00653E-00654E (confirmed: executed in the CDL runs)

sub_00653E:
		subq.w  #$0001,$0050(a0)
		bne.s   loc_00654C
		clr.b   ($FA1A).w
		jmp     sub_005BE2(pc)
loc_00654C:
		rts
