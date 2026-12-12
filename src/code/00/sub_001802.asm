; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001802: 001802-001844 (confirmed: executed in the CDL runs)

sub_001802:
		moveq.l #$00,d0
		move.b  ($F906).w,d0
		beq.s   loc_001810
		jsr     (sub_00A5F4).l
loc_001810:
		lea     ($B900).w,a1
		move.l  #$70000082,d7
		move.l  #$74000082,d6
		bsr.s   sub_001844
		lea     ($B980).w,a1
		move.l  #$78000082,d7
		move.l  #$7C000082,d6
		bsr.s   sub_001844
		lea     ($BA00).w,a1
		move.l  #$50000083,d7
		move.l  #$54000083,d6
