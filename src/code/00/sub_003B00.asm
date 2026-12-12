; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003B00: 003B00-003B12 (confirmed: executed in the CDL runs)

sub_003B00:
		bsr.s   sub_003B12
		jsr     sub_003B8A(pc)
		jsr     sub_003B4E(pc)
		jsr     sub_003C92(pc)
		jmp     loc_003CE2(pc)
