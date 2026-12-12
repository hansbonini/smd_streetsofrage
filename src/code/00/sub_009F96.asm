; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009F96: 009F96-009FE6 (confirmed: executed in the CDL runs)

sub_009F96:
		move.l  $0010(a0),d0
		move.l  $001C(a0),d1
		bpl.s   loc_009FBA
		add.l   d0,d1
		cmpi.w  #$0006,($FF02).w
		beq.s   loc_009FB0
		tst.l   d1
		bmi.s   loc_009FDC
		bra.s   loc_009FD4
loc_009FB0:
		cmpi.l  #$02F00000,d1
		bgt.s   loc_009FD4
		bra.s   loc_009FDC
loc_009FBA:
		add.l   d0,d1
		move.l  #$15100000,d2
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_009FD0
		move.l  #$14000000,d2
loc_009FD0:
		cmp.l   d2,d1
		bge.s   loc_009FDC
loc_009FD4:
		move.l  d1,d0
		move.l  d0,$0010(a0)
		rts
loc_009FDC:
		bset.l  #$00,d5
		move.l  d0,$0010(a0)
		rts
