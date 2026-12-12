; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003B8A: 003B8A-003BAE (confirmed: executed in the CDL runs)

sub_003B8A:
		move.w  $0010(a0),d0
		move.w  $0014(a0),d1
		lea     ($B900).w,a1
		moveq.l #$41,d7
loc_003B98:
		btst.b  #$00,$003A(a1)
		beq.s   loc_003BA4
		bsr.s   sub_003BAE
		bne.s   loc_003BAC
loc_003BA4:
		lea     $0080(a1),a1
		dbf     d7,loc_003B98
loc_003BAC:
		rts
