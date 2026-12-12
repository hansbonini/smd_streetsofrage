; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007214: 007214-007226 (confirmed: executed in the CDL runs)

sub_007214:
		ori.b   #$80,$0001(a0)
		lea     jtbl_007226(pc),a1
		jsr     sub_00B186(pc)
		jmp     loc_006A70(pc)
