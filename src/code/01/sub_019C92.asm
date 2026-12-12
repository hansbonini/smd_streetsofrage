; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019C92: 019C92-019CBC (confirmed: executed in the CDL runs)

sub_019C92:
		move.l  #$00004000,($FC18).w
		move.l  #$00020000,($FC1C).w
		move.l  #$00100010,($FB32).w
		moveq.l #$1F,d7
loc_019CAC:
		movem.l d7,-(a7)
		jsr     sub_0191E0(pc)
		movem.l (a7)+,d7
		dbf     d7,loc_019CAC
