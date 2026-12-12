; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00672C: 00672C-00673C (confirmed: executed in the CDL runs)

sub_00672C:
		subq.w  #$0001,$0050(a0)
		bne.s   loc_00673A
		clr.b   ($FA1A).w
		jmp     sub_005BE2(pc)
loc_00673A:
		rts
