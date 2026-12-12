; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002198: 002198-0021B4 (confirmed: executed in the CDL runs)

sub_002198:
		bsr.s   sub_0021B4
		bne.s   loc_0021B2
		jsr     sub_0038AE(pc)
		cmpi.b  #$02,$0050(a0)
		bne.s   loc_0021B2
		cmpi.b  #$03,$000A(a0)
		bne.w   sub_0039E8
loc_0021B2:
		rts
