; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D0B8: 00D0B8-00D0E6 (confirmed: executed in the CDL runs)

sub_00D0B8:
		ori.b   #$01,$0001(a0)
		move.l  #$006E0002,d0
		jsr     sub_012B0A(pc)
		move.w  a1,$0050(a0)
		move.l  #$006F0002,d0
		jsr     sub_012B0A(pc)
		move.w  a1,$0052(a0)
		move.w  #$0004,$0054(a0)
		move.b  #$01,$0030(a0)
