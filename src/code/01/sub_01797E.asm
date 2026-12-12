; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01797E: 01797E-0179AC (traced: reached by the static sweep)

sub_01797E:
		move.w  $0052(a0),d1
		moveq.l #$04,d0
		cmpi.w  #$0020,d1
		bcc.s   loc_01799C
		moveq.l #$02,d0
		cmpi.w  #$0010,d1
		bcc.s   loc_01799C
		moveq.l #$01,d0
		cmpi.w  #$0008,d1
		bcc.s   loc_01799C
		moveq.l #$00,d0
loc_01799C:
		swap    d0
		tst.b   $0061(a0)
		beq.s   loc_0179A6
		neg.l   d0
loc_0179A6:
		move.l  d0,$0020(a0)
		rts
