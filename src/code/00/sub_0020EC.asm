; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0020EC: 0020EC-002100 (confirmed: executed in the CDL runs)

sub_0020EC:
		jsr     sub_0039E8(pc)
		jsr     sub_004462(pc)
		cmpi.b  #$03,$000A(a0)
		beq.w   loc_002CD2
		rts
