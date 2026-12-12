; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002000: 002000-00201E (confirmed: executed in the CDL runs)

sub_002000:
		jsr     sub_0021B4(pc)
		bne.s   loc_00201C
		jsr     sub_0038AE(pc)
		cmpi.b  #$02,$0050(a0)
		bne.s   loc_00201C
		cmpi.b  #$03,$000A(a0)
		bne.w   sub_0039E8
loc_00201C:
		rts
