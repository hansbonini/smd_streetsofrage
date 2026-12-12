; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019C62: 019C62-019C92 (confirmed: executed in the CDL runs)

sub_019C62:
		move.b  #$01,($E0B2).w
		move.b  #$01,($E1B2).w
		move.b  #$01,($E1B3).w
		move.w  #$0020,($FB50).w
		move.l  #$FFFFF800,($E1AA).w
		move.w  #$1428,($E1A8).w
		move.l  #$00000000,($E1AE).w
		bra.s   sub_019CBC
