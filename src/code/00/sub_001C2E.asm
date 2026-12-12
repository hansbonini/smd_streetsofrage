; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001C2E: 001C2E-001C44 (confirmed: executed in the CDL runs)

sub_001C2E:
		movea.l $0004(a0),a1
		jsr     (sub_00B1A2).l
		jsr     sub_003A14(pc)
		move.b  #$01,$0051(a0)
		rts
