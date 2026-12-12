; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004104: 004104-004140 (confirmed: executed in the CDL runs)

sub_004104:
		clr.b   $0034(a0)
		clr.w   $0002(a0)
		clr.l   $0040(a0)
		clr.l   $0044(a0)
		clr.b   $0048(a0)
		clr.b   $004A(a0)
		clr.l   $004C(a0)
		clr.b   $0058(a0)
		clr.l   $005A(a0)
		clr.b   $0061(a0)
		clr.w   $0062(a0)
		clr.l   $007C(a0)
		andi.b  #$F3,$004B(a0)
		andi.b  #$38,$0059(a0)
