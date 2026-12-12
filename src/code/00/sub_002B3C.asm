; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002B3C: 002B3C-002B48 (confirmed: executed in the CDL runs)

sub_002B3C:
		jsr     sub_0039E8(pc)
		subq.b  #$01,$0041(a0)
		beq.s   sub_002B48
		rts
