; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002AE0: 002AE0-002AF0 (confirmed: executed in the CDL runs)

sub_002AE0:
		subq.b  #$01,$000D(a0)
		bne.s   loc_002AEE
		jsr     sub_003448(pc)
		jsr     sub_002B48(pc)
loc_002AEE:
		rts
