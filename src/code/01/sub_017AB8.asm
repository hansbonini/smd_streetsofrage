; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017AB8: 017AB8-017AF6 (traced: reached by the static sweep)

sub_017AB8:
		move.l  $001C(a0),d0
		add.l   d0,$0010(a0)
		move.l  $0020(a0),d0
		add.l   $0014(a0),d0
		bpl.s   loc_017ACE
		moveq.l #$00,d0
		bra.s   loc_017ADA
loc_017ACE:
		cmpi.l  #$00700000,d0
		bcs.s   loc_017ADA
		moveq.l #$70,d0
		swap    d0
loc_017ADA:
		move.l  d0,$0014(a0)
		move.l  $0024(a0),d0
		add.l   $0018(a0),d0
		cmp.l   $004C(a0),d0
		bls.s   loc_017AF0
		move.l  $004C(a0),d0
loc_017AF0:
		move.l  d0,$0018(a0)
		rts
