; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0063E4: 0063E4-0063F6 (confirmed: executed in the CDL runs)

sub_0063E4:
		cmpi.b  #$04,$000A(a0)
		bne.s   loc_0063F4
		jsr     sub_0095E8(pc)
		jmp     sub_00B17E(pc)
loc_0063F4:
		rts
