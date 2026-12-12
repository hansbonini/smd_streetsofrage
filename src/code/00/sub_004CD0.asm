; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004CD0: 004CD0-004D1E (confirmed: executed in the CDL runs)

sub_004CD0:
		cmpa.w  #$B800,a0
		bne.s   loc_004CE0
		moveq.l #$00,d0
		moveq.l #$1A,d1
		lea     data_004D30(pc),a3
		bra.s   loc_004CE8
loc_004CE0:
		moveq.l #$34,d0
		moveq.l #$F6,d1
		lea     data_004D38(pc),a3
loc_004CE8:
		lea     ($00FF600A).l,a2
		lea     $00(a2,d0.w),a2
		move.l  #$06DC06DD,$00(a2,d1.w)
		move.l  #$06DE06DF,$50(a2,d1.w)
		bsr.s   sub_004D1E
		addi.w  #$0025,d1
		move.w  d1,$005C(a2)
		cmpa.w  #$B800,a0
		bne.s   loc_004D18
		move.w  d1,$0066(a2)
		rts
loc_004D18:
		move.w  d1,$0042(a2)
		rts
