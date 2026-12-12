; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010840: 010840-01087A (confirmed: executed in the CDL runs)

sub_010840:
		tst.b   ($FF2A).w
		beq.s   loc_010868
		jsr     sub_0106EA(pc)
		jsr     sub_0107F2(pc)
		jsr     sub_011B12(pc)
		lea     (Kos_01CAEC).l,a0
		lea     ($00FF7000).l,a1
		jsr     (sub_0085A2).l
		subq.w  #$0002,($FF00).w
loc_010868:
		move.w  #$0040,($FB0C).w
		move.w  #$005A,($FB58).w
		addq.w  #$0002,($FF00).w
		rts
