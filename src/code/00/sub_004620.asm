; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004620: 004620-004650 (confirmed: executed in the CDL runs)

sub_004620:
		move.w  $0008(a0),d1
		andi.w  #$00FC,d1
		moveq.l #$00,d0
		cmpi.w  #$0068,d1
		beq.s   loc_004642
		cmpi.w  #$006C,d1
		bne.s   loc_00464E
		moveq.l #$01,d0
		cmpi.b  #$02,$0050(a0)
		bne.s   loc_004642
		moveq.l #$03,d0
loc_004642:
		tst.b   $0051(a0)
		beq.s   loc_00464E
		cmp.b   $000A(a0),d0
		beq.s   loc_00465A
loc_00464E:
		rts
