; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0179AC: 0179AC-0179F8 (traced: reached by the static sweep)

sub_0179AC:
		move.w  $0052(a0),d1
		moveq.l #$04,d0
		tst.b   $0061(a0)
		bne.s   loc_0179EA
		cmpi.w  #$0020,d1
		bcc.s   loc_0179E4
		cmpi.w  #$0008,d1
		bcs.s   loc_0179E4
		moveq.l #$02,d0
		cmpi.w  #$001A,d1
		bcc.s   loc_0179E4
		cmpi.w  #$0008,d1
		bcs.s   loc_0179E4
		moveq.l #$01,d0
		cmpi.w  #$0016,d1
		bcc.s   loc_0179E4
		cmpi.w  #$0012,d1
		bcs.s   loc_0179E4
		moveq.l #$00,d0
		bra.s   loc_0179F0
loc_0179E4:
		cmpi.w  #$0012,d1
		bcc.s   loc_0179F0
loc_0179EA:
		swap    d0
		neg.l   d0
		bra.s   loc_0179F2
loc_0179F0:
		swap    d0
loc_0179F2:
		move.l  d0,$0020(a0)
		rts
