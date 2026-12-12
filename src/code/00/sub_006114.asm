; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006114: 006114-006126 (confirmed: executed in the CDL runs)

sub_006114:
		lea     jtbl_006126(pc),a1
		ori.b   #$80,$0001(a0)
		jsr     sub_00B186(pc)
		jmp     sub_006A66(pc)
