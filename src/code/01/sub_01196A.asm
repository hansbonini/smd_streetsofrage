; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01196A: 01196A-01197E (traced: reached by the static sweep)

sub_01196A:
		lea     $000C(a1),a1
		lea     data_01197E(pc),a5
		move.l  (a5)+,(a1)+
		move.l  (a5)+,(a1)+
		move.l  (a5)+,(a1)+
		move.l  (a5)+,(a1)+
		move.l  (a5)+,(a1)+
		rts
