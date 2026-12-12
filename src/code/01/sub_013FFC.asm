; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013FFC: 013FFC-01401E (traced: reached by the static sweep)

sub_013FFC:
		moveq.l #$00,d0
		moveq.l #$00,d1
		move.w  $0028(a1),d2
		move.w  $002C(a1),d3
		subi.w  #$00A0,d2
		subi.w  #$0121,d3
		cmpi.w  #$0080,d2
		slt.b   d0
		cmpi.w  #$0018,d3
		slt.b   d1
		rts
