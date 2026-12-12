; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006DB2: 006DB2-006DDC (confirmed: executed in the CDL runs)

sub_006DB2:
		move.w  $0010(a0),d2
		move.w  $0060(a0),d3
		jsr     sub_006C6E(pc)
		move.w  d2,$0010(a0)
		move.w  d3,$0018(a0)
		move.b  #$14,$0000(a0)
		move.l  #SpriteMap_06D2A6,$0004(a0)
		ori.b   #$40,$0001(a0)
		rts
