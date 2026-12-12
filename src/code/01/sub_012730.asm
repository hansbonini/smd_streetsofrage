; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012730: 012730-012766 (confirmed: executed in the CDL runs)

sub_012730:
		lea     ($FFB6).w,a5
		move.l  (a1),d0
		andi.l  #$3FFFFFFF,d0
		move.l  (a5),d2
		andi.l  #$3FFFFFFF,d2
		cmp.l   d2,d0
		bcs.s   sub_012766
		bne.s   loc_012760
		move.w  ($FFC2).w,d1
		cmp.w   $000A(a5),d0
		bcs.s   sub_012766
		bne.s   loc_012760
		move.w  ($FF02).w,d2
		cmp.w   $0004(a5),d0
		bls.s   sub_012766
loc_012760:
		bsr.s   sub_012766
		moveq.l #$01,d0
		rts
