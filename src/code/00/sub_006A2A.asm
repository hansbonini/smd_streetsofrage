; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006A2A: 006A2A-006A46 (confirmed: executed in the CDL runs)

sub_006A2A:
		bsr.s   sub_006A60
		lea     ($FF22).w,a6
		cmpa.w  #$B800,a0
		beq.s   loc_006A3A
		lea     ($FF25).w,a6
loc_006A3A:
		moveq.l #$00,d7
		jsr     (sub_010DCA).l
		jmp     sub_004E14(pc)
