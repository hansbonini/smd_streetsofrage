; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00442C: 00442C-004462 (confirmed: executed in the CDL runs)

sub_00442C:
		move.w  $0008(a0),d0
		andi.b  #$FC,d0
		cmpi.w  #$0014,d0
		bne.s   loc_004442
		btst.b  #$07,$0059(a0)
		bne.s   loc_004460
loc_004442:
		andi.b  #$FF,$0059(a0)
		move.l  $001C(a0),d0
		add.l   d0,$0010(a0)
		move.l  $0020(a0),d0
		add.l   d0,$0014(a0)
		move.l  $0024(a0),d0
		add.l   d0,$0018(a0)
loc_004460:
		rts
