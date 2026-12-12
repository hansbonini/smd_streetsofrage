; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009214: 009214-009234 (confirmed: executed in the CDL runs)

sub_009214:
		cmpi.b  #$12,($FA30).w
		blt.s   loc_00922C
		cmpi.w  #$03E8,($FB06).w
		bgt.s   loc_00922C
		btst.b  #$07,($FC05).w
		bne.s   sub_009242
loc_00922C:
		jsr     sub_00B6DE(pc)
		jmp     loc_00AE8E(pc)
