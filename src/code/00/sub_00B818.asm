; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B818: 00B818-00B82C (confirmed: executed in the CDL runs)

sub_00B818:
		lea     ($B800).w,a1
		moveq.l #$00,d1
		moveq.l #$28,d7
loc_00B820:
		jsr     (sub_0103D0).l
		dbf     d7,loc_00B820
		rts
